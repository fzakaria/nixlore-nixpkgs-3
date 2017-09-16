From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS managing ZFS data sets with spaces in the name
Date: Sat, 16 Sep 2017 05:44:43 +0000
Message-ID: <29273.c329947668@nixpkgs.nixlore.dev>
In-Reply-To: <29273@nixpkgs.nixlore.dev>
References: <29273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29273#issuecomment-329947668
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently fstab requires it's own [escaping](https://wiki.archlinux.org/index.php/fstab) logic, space is `\040`, etc.

This is a corner case, but a pretty dangerous one, nixos-rebuild switch will hang your X11 session and so. I think `fileSystems` should handle this situation by implementing the right escaping.
