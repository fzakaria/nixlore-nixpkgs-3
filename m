From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sat, 13 May 2017 15:58:43 +0000
Message-ID: <25763.c301257101@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301257101
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check that OpenSSL or something else non-default also gets found when binutils are in PATH? Or does empty LD_LIBRARY_PATH break the test? Because libm could be found for wrong reasons.

OK, another example:
```
# nix-shell --pure -p python36 binutils --run "LD_LIBRARY_PATH=$(nix-build --no-out-link -E '(import <nixpkgs> {}).imagemagick')/lib python -c \"from ctypes.util import *; print(find_library('MagickCore-6.Q16'))\""
libMagickCore-6.Q16.so.4

# nix-shell --pure -p python36 --run "LD_LIBRARY_PATH=$(nix-build --no-out-link -E '(import <nixpkgs> {}).imagemagick')/lib python -c \"from ctypes.util import *; print(find_library('MagickCore-6.Q16'))\""
None
```
