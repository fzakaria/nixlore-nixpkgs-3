From: "xenoscopic" <xenoscopic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutagen doesn't install mutagen agents
Date: Wed, 08 Jul 2020 00:08:04 +0000
Message-ID: <81219.c655203283@nixpkgs.nixlore.dev>
In-Reply-To: <81219@nixpkgs.nixlore.dev>
References: <81219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81219#issuecomment-655203283
X-GitHub-Login: xenoscopic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexvorobiev The `mutagen-agents.tar.gz` bundle ships as part of the official releases (e.g. in the [`mutagen_linux_amd64_v0.11.5.tar.gz`](https://github.com/mutagen-io/mutagen/releases/download/v0.11.5/mutagen_linux_amd64_v0.11.5.tar.gz) bundle available [here](https://github.com/mutagen-io/mutagen/releases/tag/v0.11.5)).  It needs to be kept in sync with the version of the `mutagen` binary being installed, but it should work just fine with a `mutagen` binary built locally, so long as the versions are the same (to the patch level).

The `mutagen-agents.tar.gz` bundle can also be built locally, but doing so requires running a custom script inside the Mutagen source tree that performs the necessary cross-compilation (this bundle is a collection of cross-compiled binaries that get injected to remote systems to facilitate file synchronization and network forwarding).  I'm not sure the best way of handling that in the context of the NixOS packaging system.  Perhaps there are some custom hooks available?  At the moment, this script doesn't have a flag for building *just* this bundle (it will only be built as part of a full set of release bundles for all platforms), though I suppose such a flag could be added.

One of the downsides of doing the cross-compilation locally on Linux (or any non-macOS system) is that the C FFI bindings needed for efficient filesystem watching on macOS won't be available, so file synchronization between NixOS systems and macOS systems will suffer.  That might not be a huge loss, though.

This is why the Homebrew packages just use the official pre-built release bundles as their "source code."  It's a bit non-idiomatic, but it saves on local build times and allows for cross-compiled binaries with C FFI support.  Of course, I totally understand if that doesn't work with the NixOS package philosophy, in which case just building the bundle locally is probably the best bet.
