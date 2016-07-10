From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 16:50:08 +0000
Message-ID: <16807.c231598675@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231598675
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not accurate... We still need to bootstrap from the release tarball.
While we could in theory use old versions from the binary cache for this,
this makes it really hard if you want to bootstrap nixos for a new platform
or want to opt out of the binary cache and build it yourself. (You have to
build each version consecutively until the latest version, and you have to
keep old versions around to be able to follow the bootstrapping chain). The
only thing that's changed is that we aren't using snapshots anymore but
releases.
On Jul 10, 2016 6:42 PM, "John Ericson" notifications@github.com wrote:

> @the-kenny https://github.com/the-kenny all this was motivated by the
> understanding that 1.9.0 as the last prebuilt binary we'd use, and we'd
> bootstrap from source for there.
> 
> [Long term https://github.com/thepowersgang/mrustc existsly mainly to be
> able to bootstrap without any pre-built binaries.]
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231598329, or mute
> the thread
> https://github.com/notifications/unsubscribe/AAtRr1borBJ0N59sqSNakM1q-Jp9eHNgks5qUSENgaJpZM4JIlL3
> .
