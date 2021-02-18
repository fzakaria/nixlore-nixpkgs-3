From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor with hoogle enabled fails with null dependencies
Date: Thu, 18 Feb 2021 14:17:27 +0000
Message-ID: <82245.c781374435@nixpkgs.nixlore.dev>
In-Reply-To: <82245@nixpkgs.nixlore.dev>
References: <82245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82245#issuecomment-781374435
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jul1u5 I haven't taken a good look at this, but from reading the thread it sounds like these are your options:

1. Don't enable `hoogle`.  (You arguably don't need `hoogle` if you only depend on `base`.  You may be able to just use https://hoogle.haskell.org/.)
1. Explicitly add a dependency so your library has at least one dependency.  (Does this actually get rid of the problem?)
1. Use `developPackage` instead of `shellFor`. (Does this actually work?)
1. Investigate if the problem really is https://github.com/NixOS/nixpkgs/issues/82245#issuecomment-599130891 and send a PR fixing it to Nixpkgs.

Everyone would probably appreciate if you did 4., but that is probably the most time-consuming solution in this list :-)
