From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Thu, 08 Sep 2016 14:55:39 +0000
Message-ID: <18386.c245624991@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245624991
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I am improving the internal interface between `pkgs/top-level/default.nix` and `pkgs/top-level/stdenv.nix`, but that isn't the most important part of the pull request.  That is the first commit of the pull request.  The other commits fix behavior I would consider to be buggy, such as the native GCC and libiconv derivations depending on `crossSystem`, and other things like that.

However, saying "nixpkgs is buggy" would be a somewhat subjective: it depends on what list of features you think nixpkgs should have.  If you say that the only supported cross-compilation scenarios are the currently-passing jobs in the [nixpkgs:cross-trunk jobset](https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-jobs), then by that measure nixpkgs is not buggy, and this pull request is just adding new features.
