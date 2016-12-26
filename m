From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra not building - known issue, but no warning in manual for hydra
Date: Mon, 26 Dec 2016 11:01:51 +0000
Message-ID: <21424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21424
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I tried to set up hydra for a test-run on my laptop and it failed at:

> g++ -DHAVE_CONFIG_H -I. -I../..    -I/nix/store/xibmb4s2xah92zx2m34gng55in38l2cq-boehm-gc-7.2g-dev/include -I/nix/store/i90xvxfz44hg85yyv9px2vkkvdarfn85-nix-1.12pre4523_3b81b26-dev/include/nix -Wall -laws-cpp-sdk-s3 -g -O2 -std=c++11 -c -o s3-binary-cache-store.o s3-binary-cache-store.cc
> s3-binary-cache-store.cc:6:29: fatal error: aws/s3/S3Client.h: No such file or directory
> compilation terminated.

I have tried it as described in: ```https://nixos.org/hydra/manual/``` - i did not try the one-click install, but the channel method.

Later I found the error in ```https://github.com/NixOS/hydra/issues/322``` with links to the workarounds, but those should be mentioned either in the manual itself, or fixed. It's an inconvenience for new hydra users, that the official manual isn't working.

Posting this in ```nixpkgs``` instead of ```hydra```, so more people see it.

Happy Holidays,
ikervagyok

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21424
