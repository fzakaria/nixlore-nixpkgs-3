From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Mon, 09 Feb 2015 08:28:24 +0000
Message-ID: <6227.c73472639@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73472639
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin, I don't know how I'd prefer to remedy this issue, I haven't formed an opinion yet. So far, the options we are aware of are:
1. Add `/usr/bin/env` into the chroot environment.
   
   _Pro:_ Some builds that currently fail or require patching would succeed without patching.
   _Con:_ Builds that succeed unmodified only when `/usr/bin/env` is available might generate a broken derivation, so it would have been better to have them fail in the first place.
2. Remove `/bin/sh` from the chroot environment.
   
   _Pro:_ I can't think of anything.
   _Con:_ Some builds that currently succeed and generate working derivations would then require patching.

Are there any alternative suggestions? Further pros or cons that I missed?
