From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Sat, 30 Apr 2016 15:05:15 +0000
Message-ID: <14664.c215972083@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-215972083
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/90ee00324077acfeec88c94f3f51a5a6ef132c89/pkgs/development/compilers/gcc/builder.sh#L74

Here, the builder tries to use a single libc derivation for both /lib and /include. By default, this is set to the "dev" output, but there is no single output that provides both. Is the best way to address this to add and pass in `libcCross_dev` to point to `libCross.dev`, leaving `libCross` pointing to `libCross.out`? (

I also don't understand where/why `libcCross.dev` is being passed into the gcc-cross-final derivation rather than `libcCross.out`. I had to force it back to "out" like this:

https://github.com/NixOS/nixpkgs/commit/64876a11056feba953ee8f2d1422756a814350ce#diff-036410e9211b4336186fc613f7200b12L6870

( appending .out to glibcCross value in all-packages.nix ). What is the proper way to address this?
