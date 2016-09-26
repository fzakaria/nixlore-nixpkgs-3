From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Mon, 26 Sep 2016 10:56:20 +0000
Message-ID: <18142.c249539602@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#issuecomment-249539602
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kampfschlaefer Thanks for the review and for noticing these! I will fix that.

@edolstra

> This mostly looks good, except that I don't think we should move the NixOS testing stuff to the non-NixOS part of Nixpkgs. They're NixOS-specific after all.

I agree with this. Just to explain the motivation behind moving test functions to lib, it was to be able to easily call tests in custom projects having release.nix like files (right now this is not trivial as the test functions are in defined in `release.nix`).

What about making changes so `<nixpkgs/nixos>` exposes its `lib`.  As a result tests could be called with something like `with import <nixpkgs/nixos> {}; lib.callTest ./some-test.nix`?
Would you approve such changes?

> I don't think we need nix-run-test. IMHO it doesn't add anything over nix-build.

No problems, I will remove it and add documentation on how to run tests with `nix-build` instead.
The motivation was just to save some typing for the lazy, but I agree this is slightly an overkill.
