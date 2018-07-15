From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipmenu: init at 5.4.0
Date: Sun, 15 Jul 2018 18:56:11 +0000
Message-ID: <43494.rc202550823@nixpkgs.nixlore.dev>
In-Reply-To: <43494.patch.6c1eb15a3b6c@nixpkgs.nixlore.dev>
References: <43494@nixpkgs.nixlore.dev> <43494.patch.6c1eb15a3b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43494#discussion_r202550823
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/clipmenu.nix b/nixos/modules/services/misc/clipmenu.nix
> @@ -0,0 +1,46 @@
> [...]
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.clipmenu;
> +      defaultText = "pkgs.clipmenu";
> +      description = "clipmenu derivation to use.";
> +    };
> +
> +    install = mkOption {

Looks like this option's value has no effect at all. This is probably not what you want.
