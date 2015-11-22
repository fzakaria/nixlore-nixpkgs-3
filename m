From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wanna have some audio packages
Date: Sun, 22 Nov 2015 19:46:40 +0000
Message-ID: <11190.c158793132@nixpkgs.nixlore.dev>
In-Reply-To: <11190@nixpkgs.nixlore.dev>
References: <11190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11190#issuecomment-158793132
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious so I looked at baudline and what other distros have done:
- Debian examined it and wontfix'd it after finding out it wasn't GPL
- Gentoo has had an [ebuild](https://gitweb.gentoo.org/repo/gentoo.git/tree/media-sound/baudline/baudline-1.08-r1.ebuild) for some time
- Arch has had a [PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=baudline-bin) for some time
- OpenSUSE has had various people write specfiles, most recent seems to be [this](https://build.opensuse.org/package/view_file/home:mnhauke:sdr/baudline/baudline.spec?expand=1)
- Slackware has some [user repo](http://packages.slackonly.com/pub/packages/14.1-x86_64/ham/baudline/) in flagrant violation of the license, also a [Slackbuild](http://slackbuilds.org/slackbuilds/14.1/ham/baudline/baudline.SlackBuild)
- FreeBSD has a [distfile](https://svnweb.freebsd.org/ports/head/audio/baudline/)
- Other distros don't exist as far as baudline is concerned

Of these, only Gentoo, Arch, and Slackware provide .desktop files, and only Gentoo&Arch provide a baudline-jack.desktop file. In general the Gentoo build seems cleaner, although it does install into /opt/baudline rather than /usr. So now I know which repository to focus on for my package conversion script...
