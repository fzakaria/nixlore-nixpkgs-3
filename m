From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] user/group assertion to not exceed the 32/16 character limit
Date: Thu, 05 Apr 2018 18:42:43 +0000
Message-ID: <36556.c379037323@nixpkgs.nixlore.dev>
In-Reply-To: <36556@nixpkgs.nixlore.dev>
References: <36556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36556#issuecomment-379037323
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, @fpletz, @qknight: IMHO there is no reason to go below the `systemd` limit for group names, as the maximum group length is a [`configure` option](https://github.com/shadow-maint/shadow/blob/164dcfe65b7e81ce908121711754497c6f05a4f3/configure.ac#L283-L285) and available [since 2009](https://github.com/shadow-maint/shadow/blob/164dcfe65b7e81ce908121711754497c6f05a4f3/NEWS#L321-L328).

Besides, I checked the limit on other distros and they all use a limit of either 31 or 32 characters:

  * [Arch Linux](https://git.archlinux.org/svntogit/packages.git/commit/trunk/PKGBUILD?id=7c72b3bc3842f570b64ac1212026f718c98072a7) (since 2013)
  * [Debian](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=240456#15) (since 2004)
  * [Fedora](https://src.fedoraproject.org/cgit/rpms/shadow-utils.git/commit/shadow-utils.spec?id=e772ed6ecf59a7e90a3ecf6953676e03e00a7951) (since 2010)
  * [Gentoo even has no limit at all](https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-apps/shadow/shadow-4.5.ebuild?id=c521e61b70e6507354bbf01877197ccac5603e75#n49) (no archives, but probably > 10 years)
  * [RedHat Enterprise Linux](https://access.redhat.com/errata/RHBA-2005:164) (since 2005)

So I think we should change this to 31 or even 32 characters to be in par with the maximum user name length.
