From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.influxdb service requires java ?
Date: Mon, 08 Apr 2019 10:37:43 +0000
Message-ID: <59124.c480778655@nixpkgs.nixlore.dev>
In-Reply-To: <59124@nixpkgs.nixlore.dev>
References: <59124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59124#issuecomment-480778655
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's build a basic system with that service.
```nix
(import <nixpkgs/nixos/lib/eval-config.nix> {
  system = "aarch64-linux";
  modules = [
    ({config, pkgs, ...}:{
      services.influxdb.enable = true;

      # stuff we need to match some assertions.
      fileSystems."/" =
        { device = "/dev/disk/by-uuid/bla";
          fsType = "ext4";
        };
      boot.loader.grub.device = "/dev/sda";
      nixpkgs.config = {
        allowUnfree = true;
        oraclejdk.accept_license = true;
      };
    })
  ];
}).config.system.build.toplevel
```
Answering the question "Why depends this on that at build time?" isn't too easy to answer with the current Nix tooling, but I provided a workaround in https://github.com/NixOS/nix/issues/1918#issuecomment-444110195. So lets do
```bash
$ nix-shell -p graphviz
$ nix-store -q --graph $(nix-instantiate default.nix) \ # default.nix is that system definition above
  | dijkstra -da $(nix-instantiate -E '(import <nixpkgs> { system = "aarch64-linux"; }).oraclejdk') \
  | gvpr -c 'N[dist>1000.0]{delete(NULL, $)}' \
  | dot -Tpng > graph.png
```
On `nixos-18.09` this results in

![influx](https://user-images.githubusercontent.com/11532355/55816104-d2b1da00-5af1-11e9-92a8-1d87a5a7ca5e.png)

So it turns out, that the systemd service definition `unit-influxdb.service` is what pulls in `collectd` and that depends on `oraclejdk`. Thats why you didn't see `oraclejdk` when doing `nix-shell`. [This](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/influxdb.nix#L71) might be the line at fault here. The fact that `collectd` needs the proprietary JDK and not `openjdk` might be specific to `aarch64-linux`.
