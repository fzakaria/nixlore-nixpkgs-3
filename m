From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Mon, 01 Jul 2019 17:54:55 +0000
Message-ID: <61253.rc299154062@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc291197232@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc291197232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r299154062
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,35 +1,83 @@
> [...]
> -  buildInputs = [
> -    gtk3 libjpeg libtiff SDL gst-plugins-base libnotify freeglut xorg.libSM
> -    which
> -  ];
> +  nativeBuildInputs = [ pkgconfig which doxygen
> +    ]
> +    ++ (lib.optionals (!stdenv.isDarwin) [ wxGTK libX11 ])
> +    ++ (lib.optionals stdenv.isDarwin [ wxmac darwin.apple_sdk.frameworks.Cocoa ]);

Shamelessly, indeed :) Let's check with the author: https://github.com/NixOS/nixpkgs/commit/1285d739d8233ad7804c6eafb2f5766e021e973d#r34144461 Ideally, we would want just the bare minimum dependencies that allow wxPython4 to work. Also, if you are not going to test on darwin, then, please, don't add "support" for it.
