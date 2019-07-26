From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Fri, 26 Jul 2019 01:58:47 +0000
Message-ID: <64047.rc307563146@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc307556068@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc307556068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r307563146
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +35,43 @@ buildPythonPackage rec {
> [...]
> +      gst-plugins-base libnotify freeglut xorg.libSM ncurses
> +      requests libpng gstreamer libX11
> +      pathlib2
> +      (wxGTK.gtk)
> +  ]
> +    ++ lib.optional openglSupport pyopengl;
> +
> +  hardeningDisable = [ "format" ];

I guess this one should be self-explanatory as long as reader understands what "format" hardening option stands for. There probably is an unsafe printf/scanf expression in this code.
