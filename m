From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Wed, 10 Oct 2018 16:12:01 +0000
Message-ID: <47631.rc224144863@nixpkgs.nixlore.dev>
In-Reply-To: <47631.rc223928404@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.rc223928404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224144863
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy-audiobooks/default.nix b/pkgs/applications/audio/cozy-audiobooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, file
> +, cairo
> +, sqlite
> +, gettext
> +, gnome3
> +}:
> +
> +stdenv.mkDerivation rec {

`buildPythonApplication` takes a parameter `format` which should be set to `other` in this case

https://github.com/NixOS/nixpkgs/blob/29d0eec15faa315b45bbae08f43ac40e7cb2b4aa/pkgs/desktops/gnome-3/apps/gnome-music/default.nix#L11


This defaults to "setuptools" which is for when there's a `setup.py`
