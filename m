From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Interactions of `restartIfChanged, reloadIfChanged, stopIfChanged` is fragile
Date: Sun, 28 Apr 2024 21:09:50 +0000
Message-ID: <49528.c2081657310@nixpkgs.nixlore.dev>
In-Reply-To: <49528@nixpkgs.nixlore.dev>
References: <49528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49528#issuecomment-2081657310
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would people here agree the problem is somewhat mitigated when `reloadIfChanged` is gone and the options are somewhat documented in the manual?

No, see https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-2081649681

NixOS configuration switching is fundamentally broken because forget about `reload`: `systemctl stop + start` itself is broken, independent of the `*IfChanged` configs.

That violates the fundamental promise of NixOS, congruent configuration management: "The system runs the declared services, not some old leftover ones".

I've re-opened https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-2081649681 for that, so then this issue can be about the `*IfChanged` options again.

And I've created a PR that will hopefully help: #307562

Please help test!
