From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] move texstudio from qt4 to qt5
Date: Mon, 12 Feb 2018 21:23:12 +0000
Message-ID: <34794.c365066528@nixpkgs.nixlore.dev>
In-Reply-To: <34794@nixpkgs.nixlore.dev>
References: <34794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34794#issuecomment-365066528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34794&attempt_id=6e5953b7-b303-4b14-8a10-0428fa8ccd49)

Partial log (click to expand)
```
  memcpy(&STACK_FROM_UCONTEXT(context), &this->stack, sizeof(char*));
          ^~~~~~~~~~~~~~~~~~~
make: *** [Makefile:5048: .obj/debughelper.o] Error 1
make: *** Waiting for unfinished jobs....
latexstructure.cpp: In member function 'void StructureEntry::debugPrint(const char*) const':
latexstructure.cpp:90:2: warning: nonnull argument 'this' compared to NULL [-Wnonnull-compare]
  if (!this) return;
  ^~
builder for '/nix/store/3lpk8l5mzndx93835s3ackcvsqpp04sf-texstudio-2.12.6.drv' failed with exit code 2
error: build of '/nix/store/3lpk8l5mzndx93835s3ackcvsqpp04sf-texstudio-2.12.6.drv' failed
```
