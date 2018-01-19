From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2-cutter: init at 1.1(.0), radare2 qt gui
Date: Fri, 19 Jan 2018 20:43:41 +0000
Message-ID: <33198.rc162727686@nixpkgs.nixlore.dev>
In-Reply-To: <33198.patch.bcf81b828d7b@nixpkgs.nixlore.dev>
References: <33198@nixpkgs.nixlore.dev> <33198.patch.bcf81b828d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33198#discussion_r162727686
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7707,6 +7707,7 @@ with pkgs;
>      rubyBindings = config.radare.rubyBindings or false;
>      luaBindings = config.radare.luaBindings or false;
>    };
> +  r2-cutter = qt5.callPackage ../development/tools/analysis/cutter { };

Please use `libsForQt5`.

AUR names it `radare2-cutter` (https://aur.archlinux.org/packages/radare2-cutter/), would you like that name? I'd also rename the directory to `radare2-cutter` for consistency.
