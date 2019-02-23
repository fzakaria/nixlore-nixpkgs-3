From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build LLVM-6 for Android
Date: Sat, 23 Feb 2019 06:54:07 +0000
Message-ID: <56156.c466623337@nixpkgs.nixlore.dev>
In-Reply-To: <56156@nixpkgs.nixlore.dev>
References: <56156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56156#issuecomment-466623337
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM test failures-- the simple fix is to disable tests for at least llvm6 on Android or aarch64 or cross or whichever best captures the set of failing platforms.

More thorough fix:

* Do the LLVM6 tests pass for this platform in any other environment? (Or are they broken/invalid?)
* Why do tests fail, can these failures be ignored or are they indicative of a problem to be investigated?

I'm guessing the problem is just as you reported and not a new regression, LMK if that's incorrect since that of course changes things a bit :).
