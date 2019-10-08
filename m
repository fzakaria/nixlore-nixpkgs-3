From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: uw-imap-2007f: 1 advisory
Date: Tue, 08 Oct 2019 00:59:52 +0000
Message-ID: <70130.c539267399@nixpkgs.nixlore.dev>
In-Reply-To: <70130@nixpkgs.nixlore.dev>
References: <70130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70130#issuecomment-539267399
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that "by luck" that CVE is not actually exploitable on NixOS systems. We don't pass a proper RSHPATH value to the uwimap build system, and so it defaults to `/usr/bin/rsh` which does not exist.

Nevertheless, it's risky to keep this unpatched. Debian has a patch in their source which removes the default RSHPATH value altogether ([patch](https://sources.debian.org/data/main/u/uw-imap/8:2007f~dfsg-7/debian/patches/2013_disable_rsh.patch)), we could easily backport that. The main exploit vector is through PHP (only user of that lib), and there are also patches there that we could backport -- but I don't think these patches are useful if we just fix uwimap.
