From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage and purpose of (propagated)nativeBuildInputs in nixpkgs manual
Date: Wed, 26 Apr 2017 02:22:40 +0000
Message-ID: <1915.c297218852@nixpkgs.nixlore.dev>
In-Reply-To: <1915@nixpkgs.nixlore.dev>
References: <1915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1915#issuecomment-297218852
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the manual a while back, so this should be covered. @knedlsepp your case is exactly the sort of thorny thing I'd like to cover, so I'd like to make sure that the manual is clear to you before I close this issue. Off-hand, the relevant files are `doc/stdenv.nix` and `doc/cross-compilation.nix`.

Forgetting about cross compilation, since you use the python dep at build time it is a build-time dependency. In other words, build-time vs run-time trumps build-platform vs host-platform. However, since your check phase thus requires the C++ build to be runnable at runtime, you should disable the `checkPhase` when the build and host platforms differ.

[Actually, it's *not* as simple as build-time vs run-time trumps build-platform vs host-platform, because static linked deps are run-time (no `native`) even though those derivations are only used at build time. I guess the way to thread the needle---which I didn't think of when I updated the manual---is stuff like your check phase is actually *run* at build time, whereas the statically linked dependency is merely *linked*. Packages can be required before the platform they run on (e.g. this static linking case), but never after (something meant to run at the build platform used at run-time.). So the phases to be run, and platform to target are not quire fully co-determinant, but they certainly aren't independent.]
