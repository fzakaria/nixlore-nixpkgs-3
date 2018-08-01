From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Wed, 01 Aug 2018 18:33:35 +0000
Message-ID: <43992.rc206986828@nixpkgs.nixlore.dev>
In-Reply-To: <43992.patch.62e665e1ec92@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev> <43992.patch.62e665e1ec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#discussion_r206986828
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -57,8 +57,12 @@ in {
> [...]
>          example = literalExample "[ pkgs.gnome3.gpaste ]";
> -        description = "Additional list of packages to be added to the session search path.
> -                       Useful for gnome shell extensions or gsettings-conditionated autostart.";
> +        description = ''
> +          Additional list of packages to be added to the session search path.
> +          Useful for GNOME Shell extensions or GSettings-conditional autostart.
> +
> +          Note that this should be a last resort, patching the package is preferred (see GPaste).

Really minor punctuation nit:

"Note that this should be a last resort; patching the package is preferred (see GPaste)."
"Note that this should be a last resort, and patching the package is preferred (see GPaste)."

(either of the above is fine)
