From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 07:09:52 +0000
Message-ID: <64047.rc299331608@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299270918@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299270918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299331608
X-GitHub-Login: tbenst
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

seems like ncurses is required, too:
```
07:08:15 runner ['g++', '-shared', '-Xlinker', '-export-dynamic', 'test.cpp.1.o', '-o/build/wxPython-4.0.6/build/waf/3.7/gtk3/.conf_check_fbce68721686fe9fb8fb624442f27f19/testbuild/testprog.cpython-37m-x86_64-linux-gnu.so', '-Wl,-Bstatic', '-Wl,-Bdynamic', '-L/nix/store/0f331h72l3v42szvcqyc9pqg79ghid9m-python3-3.7.3/lib', '-lpython3.7m', '-lpthread', '-ldl', '-lcrypt', '-lncurses', '-lutil', '-lm', '-lpython3.7m', '-lpthread', '-ldl', '-lcrypt', '-lncurses', '-lutil', '-lm']
```
