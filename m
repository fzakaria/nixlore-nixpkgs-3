From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Wed, 15 Feb 2023 18:18:48 +0000
Message-ID: <72970.c1431811060@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1431811060
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i see the `bcachefs.sh` workaround has been abandoned.

Sort of. I did not mean to close the PR altogether, but I forgot I had it still opened after 9 months when I deleted the repo.

The issue with that PR was that I couldn't guarantee it would work with it mounted as the root in stage-1 and nobody tested it since then to confirm what changes would be required to make it work. I can confirm the workaround does still work when mounting with systemd though if you want to add an override in your system to get it working.

I'd like to see if it's possible to get the mounting tool that's written in rust to work.
