From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lirc: upgraded to 0.9.2a
Date: Sat, 28 Feb 2015 19:34:09 +0000
Message-ID: <6608.c76541781@nixpkgs.nixlore.dev>
In-Reply-To: <6608@nixpkgs.nixlore.dev>
References: <6608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6608#issuecomment-76541781
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, ok. I wasn't aware that building with chroot enabled was bad. I build it on ArchLinux and on NixOS. On nixos I indeed had `nix.useChroot = true;` in my configuration.

Anyway, I've disabled chroot on my Nix machine and then it failed. I patched it by replacing `#!/usr/bin/env python3` with `${python3}/bin/python3`.

Maybe unrelated, but could you explain (or link) me why chroot must be disabled? I gathered it would make a separate chroot with only the buildInput in there, but apparently not?
