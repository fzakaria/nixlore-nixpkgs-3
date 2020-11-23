From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Mon, 23 Nov 2020 20:21:14 +0000
Message-ID: <43233.c732404368@nixpkgs.nixlore.dev>
In-Reply-To: <43233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#issuecomment-732404368
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92  Correct me if otherwise, but I don't think @roconnor-blockstream was saying that it shouldn't be verified via Nix in a derivation, only that the verification shouldn't be behind a fixed output derivation like `fetchurl`.  Having a signature check take place in Nix provides assurance of build input _authenticity_ in addition to just _integrity_.

There is also another alternative I haven't seen mentioned:  Have another derivation that takes the source and signature as input, and outputs a symlink to the original source if and only if it passes a signature check.  The output of that verification derivation could then be passed as the `src` to `mkDerivation`.  This seems like more clean separation of concerns, rather than just adding signature checking as an additional setup hook in the stdenv. But, it comes at the cost of an additional derivation.  I have an example use of this idea for android APKs here: https://github.com/danielfullmer/robotnix/pull/59
