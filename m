From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: init at 0.8.3
Date: Sat, 05 Dec 2020 11:15:58 +0000
Message-ID: <84939.rc536689923@nixpkgs.nixlore.dev>
In-Reply-To: <84939.rc533131800@nixpkgs.nixlore.dev>
References: <84939@nixpkgs.nixlore.dev> <84939.rc533131800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84939#discussion_r536689923
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/ocrfeeder/default.nix b/pkgs/desktops/gnome-3/apps/ocrfeeder/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, python3
> +, gobject-introspection
> +, wrapGAppsHook
> +, tesseract4
> +, extraOcrEngines ? [] # other supported engines are: ocrad gocr cuneiform
> +}:
> +
> +stdenv.mkDerivation rec {

There is no setup.py there so it seems to make more sense to use `mkDerivation`.
