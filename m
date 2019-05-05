From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Sun, 05 May 2019 12:09:48 +0000
Message-ID: <60943.c489420534@nixpkgs.nixlore.dev>
In-Reply-To: <60943@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#issuecomment-489420534
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! Thanks a lot for taking the time! I hope not too much effort was duplicated…

Given patches were already sent to upstream as used here, it might makes sense to continue in this PR.

Could you incorporate the other changes from #53120 in here, and copy over the PR checkboxes?

---

> #53120 removed i686-linux platform, not sure why, maybe just because nobody tests it?

Oracle mentions 32-bit support as being discontinued:
from https://www.virtualbox.org/wiki/Downloads:
> If you're looking for the latest VirtualBox 5.2 packages, see VirtualBox 5.2 builds. Please also use version 5.2 if you still need support for 32-bit hosts, as this has been discontinued in 6.0. Version 5.2 will remain supported until July 2020.

I'm not sure if they actively dropped any code, but given even they don't test it, it probably makes sense to drop support on our side, too.


> How does one run the VM test?

nixos vm tests can be run via `nix-build -A nixosTests.virtualbox` (or `nix-build nixos/tests/virtualbox.nix --arg enableUnfree true -I nixpkgs=$PWD` if you want to run the unfree tests, too).

As explained in #53120, I guess the problem is somehow related due to the tests being run inside a qemu vm, but we can't really run tests elsewhere currently (see https://github.com/NixOS/nixpkgs/issues/5241 for that discussion)…
