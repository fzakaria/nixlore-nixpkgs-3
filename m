From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Mon, 03 Dec 2018 18:59:34 +0000
Message-ID: <51344.rc238395221@nixpkgs.nixlore.dev>
In-Reply-To: <51344.patch.dca6628d1a8f@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev> <51344.patch.dca6628d1a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#discussion_r238395221
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -4,6 +4,7 @@
>  , enableGhostscript ? true, ghostscript ? null, gtk3
>  , enableGtk2 ? false, pygtk ? null, gobjectIntrospection
>  , enableGtk3 ? false, cairo
> +# default backend, enabled in all-packages.nix except on darwin

Why not just put `enableTk ? !stdenv.isDarwin` in both `matplotlib/default.nix` and `matplotlib/2.nix`? You end up cross referencing twice anyway, once in nix at `top-level/python-packages.nix` and once in english in this comment (not to mention this misses the cross reference comment for `matplotlib/2.nix`).
