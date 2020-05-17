From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Sun, 17 May 2020 20:19:16 +0000
Message-ID: <74283.rc426300633@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r426300633
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,92 @@
> [...]
> +          substituteInPlace 60-srp_daemon.rules \
> +            --replace /bin/systemctl ${systemd}/bin/systemctl
> +        '';
> +        installPhase = ''
> +          mkdir -p $out/lib/udev/rules.d
> +          cp -r . $out/lib/udev/rules.d/
> +        '';
> +      }; in [ patchedUdevRules ];

If this needs to stay, the `let foo = mkDerivation … in [ foo ];` can probably be replaced by just inlining it inside the list: `[ mkDerivation …]`
