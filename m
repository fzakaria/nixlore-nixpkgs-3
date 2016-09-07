From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Wed, 07 Sep 2016 19:55:36 +0000
Message-ID: <18386.c245397336@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245397336
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My TODO list:
- [x] Don't use a long list of strings in `pkgs/stdenv/linux/default.nix` to define stdenvOverrides.
- [x] Restore the comment about `allowedRequisites` in `pkgs/stdenv/linux/default.nix` even though it looks junky.
- [x] Look for more concrete evidence of problems with the current master branch for @shlevy, and post specific error messages.  Try building `release-cross.nix` on master and on my branch and see how it goes.
- [x] Try to cross-build a native GCC 5 compiler for the Raspberry Pi to make sure that works.  Some of my changes might have broken that, because I want to ignore `libcCross` in certain places if `cross` is null.

Thank you to everyone who has contributed to the discussion so far!
