From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Tue, 21 Feb 2017 19:50:46 +0000
Message-ID: <22729.c281459722@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-281459722
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I installed the lsb-release package on NixOS 16.09 and created /etc/lsb-release, but still get:

Seems like the version in nixpkgs (currently 1.4 from 2001-01-04 :D) is outdated and still from [sourceforge](https://sourceforge.net/projects/lsb/).

I think the most recent version is 4.1 ([repo-link](http://bzr.linuxfoundation.org/loggerhead/lsb/)) or 5.0 ([news-link](https://wiki.linuxfoundation.org/lsb/start)).

We should probably upgrade the tool first and then test it again.

**Edit/Update**: Seems like the Debian guys have their [own version](https://packages.debian.org/sid/lsb-release), Arch is using [1.4](https://www.archlinux.org/packages/community/any/lsb-release/) with the correct upstream URL, Fedora and Red-Hat (etc.) use [redhat-lsb](https://rpmfind.net/linux/rpm2html/search.php?query=redhat-lsb) - The current situation seems to be pretty "interesting" :smile:

**Update2:** The most recent version in the upstream repository ([Bazaar](http://bzr.linuxfoundation.org/loggerhead/lsb/devel/si/files/head:/lsb_release/src/)) is from 2004-06-30 which probably doesn't make much of a difference (either there isn't anything to fix or they're prioritising the specification, tests, etc.). Essentially it's only a simple Bash-Script (or a Python script in case of the Debian repo).

@davidak It's working if you use pass `-a` as an argument (IIRC that's different on the Debian version). 

We could simply change the file name at line 46 (`INFO_LSB_FILE` variable) if we want to use `/etc/os-release` instead (and a symbolic link should work as well). The Bash script simply sources that file and then uses the shell variables.
