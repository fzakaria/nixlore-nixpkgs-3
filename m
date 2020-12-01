From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: init at 0.8.3
Date: Tue, 01 Dec 2020 07:50:17 +0000
Message-ID: <84939.rc533131800@nixpkgs.nixlore.dev>
In-Reply-To: <84939@nixpkgs.nixlore.dev>
References: <84939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84939#discussion_r533131800
X-GitHub-Login: jtojnar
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

Since this is a Python app, it might make sense to use `buildPythonApplication`.
