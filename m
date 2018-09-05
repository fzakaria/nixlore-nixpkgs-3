From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spacy: Fix build
Date: Wed, 05 Sep 2018 09:27:51 +0000
Message-ID: <46090.c418664009@nixpkgs.nixlore.dev>
In-Reply-To: <46090@nixpkgs.nixlore.dev>
References: <46090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46090#issuecomment-418664009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46090&attempt_id=d848f8b4-e659-4924-a44e-8b960f8fe06e)

Attempted: python36Packages.spacy, python27Packages.spacy

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
In file included from thinc/openblas.cpp:579:
/private/tmp/nix-build-python3.6-thinc-6.11.2.drv-0/thinc-6.11.2/include/cblas.h:2:10: fatal error: 'Accelerate/Accelerate.h' file not found
#include <Accelerate/Accelerate.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
error: command 'clang++' failed with exit status 1
builder for '/nix/store/cvv67b58wb97jlr734rznm6s55i7l6wx-python3.6-thinc-6.11.2.drv' failed with exit code 1
cannot build derivation '/nix/store/n6aqxhjn2y7gz4xf5306kzsgjdah0nfb-python3.6-spacy-2.0.12.drv': 1 dependencies couldn't be built
error: build of '/nix/store/443rkf73xy6bp9hcl5z36f6y4x1b3pak-python2.7-spacy-2.0.12.drv', '/nix/store/n6aqxhjn2y7gz4xf5306kzsgjdah0nfb-python3.6-spacy-2.0.12.drv' failed
```
