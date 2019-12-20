From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Fri, 20 Dec 2019 12:30:26 +0000
Message-ID: <76063.rc360353201@nixpkgs.nixlore.dev>
In-Reply-To: <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360353201
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,225 @@
> [...]
> +          This option is for xautolock-configuration compatibility & has no effect if
> +          services.xserver.xidlehook.timers is set directly.
> +        '';
> +      };
> +
> +      killer = mkOption {
> +        default = null; # default according to `man xautolock` is none
> +        example = "${pkgs.systemd}/bin/systemctl suspend";

Needs `exampleText = "\${pkgs.systemd}/bin/systemctl suspend"`, same for other `default`'s that have `${}` in them
