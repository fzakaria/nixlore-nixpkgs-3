From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overrideDerivation: fix meta handling
Date: Mon, 07 Sep 2015 00:27:21 +0000
Message-ID: <9312.c138140014@nixpkgs.nixlore.dev>
In-Reply-To: <9312@nixpkgs.nixlore.dev>
References: <9312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9312#issuecomment-138140014
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I have updated this, now it does not use stdenv directly. Instead, stdenv.mkDerivation is passed to makeOverridable, and makeOverridable exposes the whole of function applications (via override, overrideDerivation, overrideInner.overrideDerivation, overrideInner.overrideInner.overrideDerivation, etc.). For backwards compatibility lib.overrideDerivation does the last in the chain, which is mkDerivation for everything in nixpkgs.

Unfortunately functors do not work under map (https://github.com/NixOS/nix/pull/636), so this isn't mergeable at present, but it does work (with a few rebuilds due to the uses of overrideDerivation in-tree).
