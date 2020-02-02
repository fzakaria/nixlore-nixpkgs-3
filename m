From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Sun, 02 Feb 2020 00:32:57 +0000
Message-ID: <77347.rc373810512@nixpkgs.nixlore.dev>
In-Reply-To: <77347.patch.4e155430ab76@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev> <77347.patch.4e155430ab76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#discussion_r373810512
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rxvt-unicode-plugins/default.nix b/pkgs/applications/misc/rxvt-unicode-plugins/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  resize-font = callPackage ./urxvt-resize-font { };
> +
> +  tabbedex = callPackage ./urxvt-tabbedex { };
> +
> +  theme-switch = callPackage ./urxvt-theme-switch { };
> +
> +  vtwheel = callPackage ./urxvt-vtwheel { };
> +

I'm seeing these used to be in `all-packages.nix` but are now available under `nixpkgs.rxvt-unicode.plugins`.
Are there aliases for these?
