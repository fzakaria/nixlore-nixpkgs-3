From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 04 Jan 2017 19:17:42 +0000
Message-ID: <21268.c270460302@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-270460302
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp what worries me about trying to all boostrapping with one fixpoint is that in my mind the fix-extend ideom has always been that all used derivations should make it into the final fixed attribute set: i.e. `self` should be used the vast majority of the time, and when `super` is used, the value referenced via `super` should "never be used again". This is irreconcilable with how bootstrapping works right now.

Furthermore for cross, different bootstrapping steps come from calling `top-level/default.nix` in different ways---instead of there being multiple versions in use for a just few bootstrap packages, there's multiple versions (native, native-cross, and foreign) for *every package* potentially in use (while many compilers don't make sense at runtime in practice, a lot of run-time stuff also makes sense at build-time).

I do get that [`pkgs/stdenv/booter.nix`](https://github.com/NixOS/nixpkgs/pull/21268/files#diff-19c9515018ff76dea736b57000a62d5b) looks a like another layer of a fix-extend, done in a more ad-hoc way, which seems redundant and costly and ugly, but I can't get over the feeling that for the reasons above, boostraping and customizing are mostly orthogonal concerns, and should be handled in different ways.

----

https://github.com/NixOS/nixpkgs/pull/21415 contains the first few of these commits and just codifies the status quo with `booter.nix`. I suggest we talk about the virtue of that abstraction there---and I kind of hope we merge that one even if we ultimately do try to use fix-extends for everything as it still serves as an intermediate cleanup-step.

The changes just in this PR for cross compiling add `buildPackages` which is very expensive due to the splicing I as mention above, but does further clarify the distinction between overriding and customizing, hence why I have both PRs open.

https://github.com/NixOS/nix/issues/1080, which I've updated since you last responded, talks about how to *also* use `buildPackages`, in conjunction with this proposed runtime-only dependency feature, to implement security updates in a rather different way. It's rather more work---too much for 17.03 so I still want to do your way in the interim---but does avoid the alias issues, and forces us to make sure that the path-patching does work absent of the package actually being replaced.
