From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq build failure blocks KDE applications
Date: Wed, 19 Feb 2020 12:15:08 +0000
Message-ID: <80514.c588194514@nixpkgs.nixlore.dev>
In-Reply-To: <80514@nixpkgs.nixlore.dev>
References: <80514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80514#issuecomment-588194514
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the kernel update, SIOCGSTAMP is now defined in linux/sockios.h (see also https://bugs.gentoo.org/690788 and http://thekelleys.org.uk/gitweb/?p=dnsmasq.git;a=commitdiff;h=3052ce208acf602f0163166dcefb7330d537cedb )

I will try to prepare a patch for it.
