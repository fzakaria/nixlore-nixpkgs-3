From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Wed, 27 Nov 2019 14:41:50 +0000
Message-ID: <74283.rc351325619@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r351325619
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,78 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.rdma-core ];
> +    services.udev.packages =
> +      let patchedUdevRules = pkgs.stdenv.mkDerivation {

It seems like this would be better expressed as `runCommand` as well:

```
runCommand "patched-${pkgs.rdma-core.name}-udev-rules" {
 preferLocalBuild = true;
} ''
  mkdir -p $out/lib/udev
  cp -r {${pkgs.rdma-core},$out}/lib/udev/rules.d
  substituteInPlace $out/lib/udev/rules.d60-srp_daemon.rules \
            --replace /bin/systemctl ${pkgs.systemd}/bin/systemctl
''
