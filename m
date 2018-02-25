From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Sun, 25 Feb 2018 23:24:52 +0000
Message-ID: <35543.c368355117@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368355117
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Erm, generally the check for "is cross-compiling" is `hostPlatform != buildPlatform'.

The Nixpkgs manual helps explain these, although even so they're a bit hard to follow :innocent:.

However, from the manual, `nativeBuildInputs`:

> A list of dependencies whose host platform is the new derivation's build platform, and target platform is the new derivation's host platform.

So, for building perl that runs on RISC-V (host=riscv, build=x86_64), nativeBuildInputs will give you packages that are:
host == (new derivation's build) == x86_64 -- that is, it will run on the current builder
target == (new derivation's host) == RISC-V -- that is, the compiler will generate code for RISC-V.

So the fact that `nativeBuildInputs = [ ...compiler-package ];` gives you a cross-compiler is not surprising.

What *is* surprising is that `depsBuildBuild = [ ... ];` doesn't work., since according to docs depsBuildBuild is:

> A list of dependencies whose host and target platforms are the new derivation's build platform. This means a -1 host and -1 target offset from the new derivation's platforms. They are programs/libraries used at build time that furthermore produce programs/libraries also used at build time. If the dependency doesn't care about the target platform (i.e. isn't a compiler or similar tool), put it in nativeBuildInputs instead.

Actually, would `depsBuildBuild = [ gcc6 ]` work? I think that's the intended usage?

Anyway I think this is clearly a source of confusion and we should try to sort this out.  Hopefully @Ericson2314 will be by soon :).
