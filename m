From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update cups to 2.0.2
Date: Sun, 03 May 2015 10:21:01 +0000
Message-ID: <7654.c98464854@nixpkgs.nixlore.dev>
In-Reply-To: <7654@nixpkgs.nixlore.dev>
References: <7654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7654#issuecomment-98464854
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rename `cups.service` to `cupsd.service` because it's the official name

What do you mean by _official name_?

It seems that CUPS started shipping systemd units with 2.0, that’s great. In this case we should try to use their units as much as possible. But the _official name_ in this case is `org.cups.cupsd.service`, not `cupsd.service`.

There are two ways to proceed with the naming issue.
-   Stick to the upstream name `org.cups.cupsd.service`. That’s :scream_cat: but [Apple doesn’t care](http://cups.org/pipermail/cups-devel/2014-October/015372.html).
  - Arch [decided](https://bugs.archlinux.org/task/42231#comment128929) to go this way.
-   Do as everyone else does — rename it to `cups.service` to save extra typing.
  - [Fedora](http://pkgs.fedoraproject.org/cgit/cups.git/tree/cups.spec?id=48ae2e18ed65b87a31695e2b2625772ad154a18d#n332)
  - [Gentoo](https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/net-print/cups/files/cups-2.0.2-rename-systemd-service-files.patch)
  - Debian (no idea how their packaging works, so the best link I have is [this Changelog](http://metadata.ftp-master.debian.org/changelogs//main/c/cups/cups_2.0.2-2_changelog))
