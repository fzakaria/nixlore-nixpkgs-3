From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond{,-unstable}: fails to find essential fonts
Date: Wed, 23 Dec 2026 04:39:41 +0000
Message-ID: <475517.c7979610671@nixpkgs.nixlore.dev>
In-Reply-To: <475517@nixpkgs.nixlore.dev>
References: <475517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475517#issuecomment-7979610671
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223043941.eKip0S0syXeg2qqnNw4th-7z6AC_TL_U7JdDqlpL0es@z>

There's already some code that doesn't do much here (it sets the envvar for the build environment rather than adding it to the wrapper, but nonetheless it seems someone considered the fix before)

https://github.com/NixOS/nixpkgs/blob/e3cfdb2f060ee80e3655376d40a90dd24ab4ae9a/pkgs/by-name/li/lilypond/package.nix#L152-L157

* (prior issue #209525)

Anyway, I don't want to move the fix into lilypond itself, since my fix is for modifying the wrapper and avoiding an entire rebuild just to adjust the font list
