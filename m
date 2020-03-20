From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin regressions on hydra
Date: Fri, 20 Mar 2020 17:20:26 +0000
Message-ID: <82893.c601818035@nixpkgs.nixlore.dev>
In-Reply-To: <82893@nixpkgs.nixlore.dev>
References: <82893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82893#issuecomment-601818035
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started getting build errors for Go-based packages likes sops when installing from nixpkgs-unstable on Darwin. I see the same error in the Hydra build log for sops.
```
# crypto/x509
/nix/store/216xqy610r0c3wm2zcf0hh9wsz6nhimv-go-1.14/share/go/src/crypto/x509/root_cgo_darwin.go:17:10: fatal error: 'Security/Security.h' file not found
#include <Security/Security.h>
         ^~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
