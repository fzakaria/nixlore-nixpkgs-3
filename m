From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Mon, 01 Jul 2019 17:58:09 +0000
Message-ID: <61253.rc299155274@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc291197519@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc291197519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r299155274
X-GitHub-Login: veprbl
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

Well, wxGTK is just wxWidgets with GTK backend. 
And here is a definition of `wxGTK.gtk` https://github.com/NixOS/nixpkgs/blob/863bc6ed94895c340dd19c089b84b7e004c34198/pkgs/development/libraries/wxwidgets/3.1/default.nix#L81, so, perhaps, in your expression you want to use `wxGTK.gtk` instead of `gtk3` or `gtk2`.
