From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 01:58:30 +0000
Message-ID: <64047.rc299277649@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299270918@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299270918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299277649
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +37,43 @@ buildPythonPackage rec {
> [...]
> +
> +  buildInputs = with python3Packages; [ libjpeg libtiff SDL
> +      gst-plugins-base libnotify freeglut xorg.libSM ncurses
> +      requests libpng gstreamer
> +      pathlib2
> +      (wxGTK.gtk)
> +  ]
> +    ++ (lib.optional openglSupport pyopengl);

According to https://github.com/wxWidgets/Phoenix/blob/wxPython-4.0.6/README.rst#prerequisites and https://github.com/wxWidgets/Phoenix/blob/wxPython-4.0.6/requirements/devel.txt
the following inputs are not needed:
`ncurses`, `libpng`, `pyopengl`
