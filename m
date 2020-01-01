From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix static building for ocaml-ng
Date: Wed, 01 Jan 2020 21:06:37 +0000
Message-ID: <73820.c570083589@nixpkgs.nixlore.dev>
In-Reply-To: <73820@nixpkgs.nixlore.dev>
References: <73820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73820#issuecomment-570083589
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to submit a PR adding support for OCaml >= 4.08, but I'm still having an issue where I can't use packages that build with `topkg`. I keep getting e.g.:

```

building
No such package: topkg
File "./pkg/pkg.ml", line 4, characters 5-10:
4 | open Topkg
         ^^^^^
Error: Unbound module Topkg
builder for '/nix/store/7gfy9f8ai9bwbv1q112v3d40nwgas8w4-ocaml4.09.0-fmt-0.8.5-x86_64-unknown-linux-musl.drv' failed with exit code 2
```

Any pointers on what to look for here would be appreciated. I tried messing with `nativeBuildInputs` (added both `topkg` and `findlib`) but it doesn't seem to change anything.
