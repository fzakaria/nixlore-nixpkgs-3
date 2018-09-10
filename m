From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Mon, 10 Sep 2018 15:06:44 +0000
Message-ID: <45717.c419947099@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-419947099
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These system strings are what I and other people know, this other stuff I have no idea even existed.

So what? The deprecation warning brings awareness to the new interface. It's absurd to argue against advertising the new interface and then complain it's not well known.

> Will it return "5tel" or 5 on armv5tel-linux?

5

> e.g what's this stdenv.hostPlatform.parsed.cpu.version even gonna return on an x86_64?

The field is only present for ARM, as it's not clear what it should be elsewhere when we don't have multiple versions anyways.

> Now yes that will assume Linux, but that's the only OS supported on ARMv6 anyway

iOS. I do use Nix and nixpkgs to build iOS apps for work, so this is not at all hypothetical.

But that to me is besides the point. Except for things like prebuilt binaries, it's usually clear when some change is because of the OS or because of the CPU. If say, we're supporting `aarch64-linux`, some `arm-linux`, and `x86_64-linux`, two orthogonal conditions is much better style than one fat condition on the system. It's crucial to push the interfaces coax developers in the direction of better code.

> In fact I don't even know if -latomic is needed on non-GCC-using platforms or is it actually going to break things there.

It is not unlikely one would want to use Clang for these things. compiler-rt provides atomics too, but either library can be used.

> Same thing, if there is no real practical difference, the interface that people know is better.

As an aside, I'm not even sure it is a better known interface. Outside of Nix I probably see `x86_64-unknown-linux-gnu` more than `x86_64-linux`.

But yes, I do concede that at the moment prebuilt binaries tend do only bother with one ABI per CPU+OS.
