From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: 4.8.4 -> 4.8.8
Date: Fri, 09 Nov 2018 13:36:08 +0000
Message-ID: <50019.c437361264@nixpkgs.nixlore.dev>
In-Reply-To: <50019@nixpkgs.nixlore.dev>
References: <50019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50019#issuecomment-437361264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50019&attempt_id=ed405850-3a3f-44cf-8612-7345822fe43b)

Attempted: opencpn

Partial log (click to expand)
```
    fullURLRef = CFURLCreateFromFSRef(NULL, fsRef);
                 ^
./src/common/filefn.cpp:877:14: error: use of undeclared identifier 'CFURLGetFSRef'
        if ( CFURLGetFSRef(url, fsRef) == false )
             ^
65 warnings and 2 errors generated.
make: *** [Makefile:28797: basedll_filefn.o] Error 1
builder for '/nix/store/lz90x9zmnva32gsz6bjbc6msbrqsrlib-wxwidgets-3.0.4.drv' failed with exit code 2
cannot build derivation '/nix/store/zyigmw64yvy49fs4b3d72cqq0qrpqcmj-opencpn-4.8.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zyigmw64yvy49fs4b3d72cqq0qrpqcmj-opencpn-4.8.8.drv' failed
```
