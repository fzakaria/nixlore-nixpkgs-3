From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 06:45:35 +0000
Message-ID: <64047.rc299324130@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299271241@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299271241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299324130
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +37,43 @@ buildPythonPackage rec {
> [...]
> -    which
> -  ];
> +  nativeBuildInputs = [ pkgconfig which doxygen wxGTK libX11 ];
> +
> +  buildInputs = with python3Packages; [ libjpeg libtiff SDL
> +      gst-plugins-base libnotify freeglut xorg.libSM ncurses
> +      requests libpng gstreamer
> +      pathlib2

surprisingly, this is needed on python3, too.
