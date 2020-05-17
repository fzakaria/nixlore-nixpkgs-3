From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Sun, 17 May 2020 20:14:43 +0000
Message-ID: <74283.rc426300158@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r426300158
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,92 @@
> [...]
> +    services.udev.packages =
> +      let patchedUdevRules = pkgs.stdenv.mkDerivation {
> +        name = "patched-${pkgs.rdma-core.name}-udev-rules";
> +        src = "${pkgs.rdma-core}/lib/udev/rules.d";
> +        phases = ["unpackPhase" "patchPhase" "installPhase"];
> +        patchPhase = ''
> +          substituteInPlace 60-srp_daemon.rules \
> +            --replace /bin/systemctl ${systemd}/bin/systemctl

This should be `/run/current-system/sw/bin/systemctl` - we always want to talk with the systemctl of the running system.
