From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 18 Sep 2018 08:59:26 +0000
Message-ID: <46534.c422313794@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-422313794
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nodejs-8_x:
```sh
$ nix build -f cross.nix nodejs-8_x
builder for '/nix/store/b1jbv9iw0bq9r9i1p6mlj4hw834m8m58-lz4-1.8.2-x86_64-linux-gnu.drv' failed with exit code 2; last 10 log lines:
  compiling dynamic library 1.8.2
  x86_64-linux-gnu-gcc: error: /nix/store/4rksyy9pyzd7xdm85ay5xzbc7p1qn91g-lz4-1.8.2-x86_64-linux-gnu/lib/liblz4.1.dylib: No such file or directory
  x86_64-linux-gnu-gcc: error: 1: No such file or directory
  x86_64-linux-gnu-gcc: error: 1.8.2: No such file or directory
  x86_64-linux-gnu-gcc: error: unrecognized command line option '-install_name'
  x86_64-linux-gnu-gcc: error: unrecognized command line option '-compatibility_version'
  x86_64-linux-gnu-gcc: error: unrecognized command line option '-current_version'; did you mean '-Wconversion'?
  make[1]: *** [Makefile:104: liblz4.1.8.2.dylib] Error 1
  make[1]: Leaving directory '/private/var/folders/lg/gsg812dx2llcqvrxfchsngn80000gp/T/nix-build-lz4-1.8.2-x86_64-linux-gnu.drv-0/source/lib'
  make: *** [Makefile:61: lib-release] Error 2
```
