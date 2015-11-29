From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell package sets: add profiled versions
Date: Sun, 29 Nov 2015 15:13:09 +0000
Message-ID: <11315.c160421817@nixpkgs.nixlore.dev>
In-Reply-To: <11315@nixpkgs.nixlore.dev>
References: <11315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11315#issuecomment-160421817
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be cleaner for the special case of providing profiled libraries, but this interface is way less powerful than the overriding one. For example, how do we cope with people who want to build Haskell packages without running the test suite? Without shared libraries? Without object splitting? The list of build options goes on and on, and so far overriding `mkDerivation` is the only mechanism that can solve all these use cases.

There is an ongoing discussion about improvements of the user interface at http://lists.science.uu.nl/pipermail/nix-dev/2015-October/018379.html, and the subject of providing special attributes has come up. I like the idea, basically, but if we go for that approach then I want a solution that solves more than just the profiling case.
