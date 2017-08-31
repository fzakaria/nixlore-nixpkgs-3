From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introducing mkRustCrate
Date: Thu, 31 Aug 2017 06:49:46 +0000
Message-ID: <24991.c326206442@nixpkgs.nixlore.dev>
In-Reply-To: <24991@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991#issuecomment-326206442
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be very convenient if 2 things happened to `generate-nix-pkg` (via cli argument or not)

1) The top line of the generated output is this: `with import <nixpkgs> {};` it would be better if it was: `{ mkRustCrate fetchzip }:`
This allows the generated output to be used without including the whole nixpkgs, most likely the generated code would be used as part of a larger project so `<nixpkgs>` will be included elsewhere. Also I'll be making changes to `mkRustCrate` so this way I can select exactly which `mkRustCrate` is pulled in.

2) For every crate derivation an indirection is introduced, for example include a line `libc = libc_0_2_29 {};` where `libc` always points to the latest `libc_x_x_x` derivation in the generated set.
This allows projects to say they want to always have the latest crate derivation, which localizes maintenance to just generating the nix output and running a test to see that things still build/work.
In the case the latest crate derivation doesn't work one can default to an explicitly versioned crate derivation.

my 2c worth.

Really love this work, kudos!
