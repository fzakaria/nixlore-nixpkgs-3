From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Sat, 13 May 2017 00:58:46 +0000
Message-ID: <18995.c301215275@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-301215275
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than have the cc-wrapper require opt-*out*, how about we do this: make hardening opt-*in*, but we'll make the stdenv do the opting-in by default. We could have `add-hardening.sh` look for something like `$NIX_CC_HARDENING_ENABLE`, which would have all the non-disabled flags handed off from the Nix expression side -- the idea being that this should require no changes to the API of `stdenv.mkDerivation`. If that sounds good, I could try to whip up a PR over the next week or two (a little too busy to get to it at the moment) -- or someone else can take a stab at it now, if they'd like.
