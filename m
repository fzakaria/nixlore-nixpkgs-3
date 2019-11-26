From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Tue, 26 Nov 2019 18:35:52 +0000
Message-ID: <74283.rc350913838@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r350913838
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,78 @@
> [...]
> +          cp -r . $out/lib/udev/rules.d/
> +        '';
> +      }; in [ patchedUdevRules ];
> +
> +    # Units
> +    systemd.units = with pkgs; {
> +      "ibacm.service".text =
> +        builtins.readFile "${rdma-core}/lib/systemd/system/ibacm.service";

This wont work in restricted mode and probably also reads outside of the sandbox. Since `readFile` isn't really "pure" as it is used here.

I would recommend going for something like I sketched below for all your units. That removes the need for `readFile` and also is a lot shorter / more readable(?).

```
let
  mkUnit = name: lib.nameValuePair name ({
    unit = pkgs.runCommand "unit" { preferLocalBuild = true; } ''
      mkdir -p $out
      ln -s ${rdma-core}/lib/systemd/system/${name} $out/${name}
    '';
  });
in {
  systemd.units = lib.listToAttrs (map mkUnit [
    "ibacm.socket"
    "iwpmd.service"
    "rdma-hw.target"
    "rdma-load-modules@.service"
    "rdma-ndd.service"
    "srp_daemon_port@.service"
    "srp_daemon.service"
  ]);
}
```
