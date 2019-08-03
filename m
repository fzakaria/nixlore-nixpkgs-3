From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Sat, 03 Aug 2019 05:40:21 +0000
Message-ID: <64594.c517896709@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#issuecomment-517896709
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, okay, apparently I can create an out-of-tree module that sets `system.activationScripts.users = lib.mkForce ""` and then does what this PR does in lieu of the default behavior.

Is there a better way to let an out-of-tree module hook into this process, rather than using `mkForce`?

I think these commits are still worth merging as general cleanups to `activation-script.nix`:

- a3180b5fc34a68aac245533b2ab52549148c0634
- 04da25cd20da2a9aea032e57eb80648e55de8cc6

And these are general cleanups to `update-users-groups.pl`:

- 4985e7908f94abed053480c4ee3dffbee301069c
- 4c141b3594cc17c7d6b24201118e0a3e108e0bc9

I also have a pile of other cleanups on my https://github.com/jameysharp/nixpkgs/commits/deactivation branch, which don't have much to do with each other aside from eliminating various activation scripts. Should I pile everything that's ready into one new PR, or try to group them vaguely logically?
