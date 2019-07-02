From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 07:00:44 +0000
Message-ID: <64047.rc299328585@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299278096@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299278096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299328585
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +37,43 @@ buildPythonPackage rec {
> [...]
> -  ];
> +  doCheck = false;
>  
> -  buildInputs = [
> -    gtk3 libjpeg libtiff SDL gst-plugins-base libnotify freeglut xorg.libSM
> -    which
> -  ];
> +  nativeBuildInputs = [ pkgconfig which doxygen wxGTK libX11 ];

@veprbl if I do this, the build fails *shrug*
