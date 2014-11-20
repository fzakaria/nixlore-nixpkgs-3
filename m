From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: xwayland
Date: Thu, 20 Nov 2014 10:10:37 +0000
Message-ID: <5061.c63786600@nixpkgs.nixlore.dev>
In-Reply-To: <5061@nixpkgs.nixlore.dev>
References: <5061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5061#issuecomment-63786600
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build in chroot, because it tries to write to `/var/tmp`. (I strongly recommend using chrooted builds for nixpkgs contributions at least.)

There may be more problems with xkb handling. Our server is patched to use `$XKB_BINDIR`. I know no details ATM, but surely there were some reasons for such special handling.
