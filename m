From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Mon, 01 Jul 2019 16:47:25 +0000
Message-ID: <61253.rc299131125@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc291197519@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc291197519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r299131125
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,35 +1,83 @@
> [...]
> +    ++ (lib.optionals (!stdenv.isDarwin) [ wxGTK libX11 ])
> +    ++ (lib.optionals stdenv.isDarwin [ wxmac darwin.apple_sdk.frameworks.Cocoa ]);
> +
> +  buildInputs = with python3Packages; [ gtk3 libjpeg libtiff SDL gst-plugins-base libnotify freeglut xorg.libSM ncurses
> +      requests libpng gstreamer wxGTK
> +      /* webkitgtk gstreamer-plugins-base */
> +  ]
> +    ++ (lib.optionals (!stdenv.isDarwin) [  (wxGTK.gtk) ])

Honestly, I'm not completely sure about the differences between `wxGTK` / `wxGTK.gtk` / `gtk3`, but it takes about an hour to build so painful to figure out what is unnecessary with my limited knowledge. Is `wxGTK.gtk` automatically included with `wxGTK`? Let me know if you have any insight
