From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: Fix linking to gmp library and cc
Date: Fri, 29 Mar 2019 20:18:13 +0000
Message-ID: <58319.c478136189@nixpkgs.nixlore.dev>
In-Reply-To: <58319@nixpkgs.nixlore.dev>
References: <58319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58319#issuecomment-478136189
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't solve the darwin issue.. I have no idea what's up with that tbh. Maybe something during the compilation of Prelude failed, making DecEq unavailable, dunno

This is the error for future reference:
```
Type checking ./Control/Isomorphism/Extra.idr
./Control/Isomorphism/Extra.idr:14:9:
   |
14 | swapped : DecEq a => (l : a) -> (r : a) -> Iso a a
   |         ^
When checking type of Control.Isomorphism.Extra.swapped:
No such variable DecEq

builder for '/nix/store/qib47cxnxl50vak43a0vk07rzmcvj57f-idris-contrib-1.3.1.drv' failed with exit code 1
```

I think I'll just merge this for now, idris currently is in an almost unusable state, so anything is an improvement.
