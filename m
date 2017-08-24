From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Thu, 24 Aug 2017 09:34:25 +0000
Message-ID: <9415.c324585120@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-324585120
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to understand the issue. OpenGL is, by definition, impure. You need to link with the system provided libGL.so to get something working with hardware acceleration.

We usually link with the libGL provided in nixpkgs in the package `mesa-noglu`, and that one fails at loading the necessary shared libraries. Most of the "hackish" solutions involves copying the shared libraries in `/run/...` plus changing the `runpath` of them and all of their recursive dependencies. This is complicated, system dependent and highly intrusive.

Another solution proposed in `nix-install-vendor-gl.sh` is to install in the nix store the same driver and library as those provided by the system. This seems a good idea, however it is a pain to work for any system, any driver version, ... As far as I know, it only support nvidia main line of driver, on ubuntu.

However, it is possible to add to our executable a runpath (in last position) which is the one of the host system (usually /usr/lib). This way, the program will find the system libGL. However it stills fail to link because the system libGL have an empty `runpath`: it depends on the system dynamic loader builtin list. The nix dynamic loader does not comes with this list.

What will happen if we ask the nix dynamic loader to respect the system provided library configuration AFTER the `runpath` provided inside the executable / shared libraries? I have the feeling that it will not break anything nix related, because a correctly built nix package should find its dynamic library in the directory provided as runpath, however it may fix most of the issues with OpenGL, and, I hope, may also work with weird configurations such as primus.

Did I miss something?

Side note: the case where you are sure you want the software mesa GL can be handled differently, by, for example, providing a "mesa-pure" package.
