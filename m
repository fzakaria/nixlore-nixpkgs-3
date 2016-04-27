From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation: native derivations and `stdenv.cross`
Date: Wed, 27 Apr 2016 15:45:22 +0000
Message-ID: <14965.c215126077@nixpkgs.nixlore.dev>
In-Reply-To: <14965@nixpkgs.nixlore.dev>
References: <14965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14965#issuecomment-215126077
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314: I pushed the current state of my WIP to https://github.com/vcunat/nixpkgs/compare/kt/cross...vcunat:v/cross-native-rework The main idea is to use `pkg.override` to pass a different stdenv. That can't cover some edge cases, e.g. it will only work "below" callPackage and not in all-packages.nix, but I can't see any better way ATM.
