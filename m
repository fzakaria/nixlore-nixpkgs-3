From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Wed, 16 Dec 2015 21:49:00 +0000
Message-ID: <11740.c165260330@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-165260330
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @nathanielbaxter, @jgeerds, @vcunat, and @offlinehacker for involvement in #3989 and #4185.

Could the issue be at https://github.com/NixOS/nixpkgs/blob/1a86bf8aae151c40747f4e47e791356ff0084e2b/nixos/modules/hardware/video/ati.nix#L22 where `libPath` is set?

Setting `environment.extraInit = pkgs.lib.mkIf (videoDriver == "ati_unfree") "export LD_LIBRARY_PATH=${pkgs.gcc_multi.cc}/lib:${pkgs.gcc_multi.cc}/lib64:$LD_LIBRARY_PATH'';` and creating the `/usr/X11R6/lib64/modules/dri` -> `/run/opengl-driver/lib/dri` symlink causes `glxinfo` to segfault but gets rid of the above errors.
