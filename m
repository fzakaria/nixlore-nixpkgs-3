From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Fri, 18 Sep 2015 16:16:10 +0000
Message-ID: <9848.c141496722@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-141496722
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setuid programs were never a good idea on _any_ distribution, but they're especially problematic on NixOS because Nix doesn't support them. So we need hacks like setuid wrappers to support them. The fewer setuid binaries we have, the better. There are cases where we don't have an alternative for making something setuid at the moment (e.g. `passwd`), but IMHO that's not the case for mount - we've done fine without setuid mount for years.
