From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.0 -> 1.1
Date: Wed, 23 Oct 2019 10:24:30 +0000
Message-ID: <71612.c545376621@nixpkgs.nixlore.dev>
In-Reply-To: <71612@nixpkgs.nixlore.dev>
References: <71612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71612#issuecomment-545376621
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel extracts itself to a cache directory every time it’s run (yes, that is as silly as it sounds).

For the tests we have an optimization in place, which puts that cache directory in a derivation, so that bazel doesn’t extract itself for every single test.

There is some magic, so we have a sanity-check in place in the setup code:

https://github.com/NixOS/nixpkgs/blob/93e01f3dcdf48416fccb77f392289b76019f3d0d/pkgs/development/tools/build-managers/bazel/default.nix#L169-L185

This sanity-check is getting broken now. This probably means one of the following:
- new bazel changed their `install_base` on darwin
- nix changed something with how tmpdir and sandboxes work on darwin
- the ofborg builder changed its darwin configuration to do more or less sandboxing

Since macOS’s sandboxing is highly primitive, nix builds are kind of leaky there.

I see two ways forward:
- special case the extraction drv to only fire on non-darwin
- add a TODO and merge with failing tests on darwin (we already have an issue for broken bazel tests on darwin)
