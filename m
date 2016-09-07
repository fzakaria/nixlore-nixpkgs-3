From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Wed, 07 Sep 2016 18:25:57 +0000
Message-ID: <18386.c245373009@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245373009
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314: Yes, the `allPackages` function is used by stdenv to bootstrap itself, but from the perspective of the stdenv expressions, that is now just a simple function call instead of an actual `import`, so I think it's easier to think about even though it has a similar effect.  I think it's good that `top-level/stdenv.nix` doesn't really know how to build packages, it just knows that it has this function that can take a stdenv and return package expressions.  If you pass the `bootStdenv` argument to `allPackages` during the process of making a stdenv, there should be no risk of circular dependencies as `allPackages` evaluates.

What do you mean when you say there is no mass-rebuild risk?  You're talking about your own pull request?
