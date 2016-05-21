From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Manual: Explicitly mark commands that require to be run as root
Date: Sat, 21 May 2016 11:41:28 +0000
Message-ID: <15589.c220773261@nixpkgs.nixlore.dev>
In-Reply-To: <15589@nixpkgs.nixlore.dev>
References: <15589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15589#issuecomment-220773261
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> \# vs $ is very old school and requires common knowledge.

Indeed, it isn't too obvious at first, that's why I included a note in the preface:
``` xml
<note>Commands prefixed with <literal>#</literal> have to be run as
root, either requiring to login as root user or temporarily switching
to it using <literal>sudo</literal> for example.</note>
```
In its current state, the manual requires some basic knowledge about the *NIX environment and I think it can be assumed that the reader is already familiar with this convention (`#` vs. `$`), since it's used in a lot of documentation outside of the NixOS manual. Examples:
- Archlinux documentation
- Gentoo Handbook/Wiki
- Fedora documentation
- Debian installation manual (Wiki is somewhat inconsistent)
- (FreeBSD handbook)

(FWIW, the UNIX and Linux System Administration Handbook also uses this convention)

Places where I've seen `sudo` being used explicitly:
- Ubuntu (help.ubuntu.com)

Interestingly, the [Gentoo wiki](https://wiki.gentoo.org/wiki/Handbook:AMD64/Full/Working#Maintaining_software) prefixes commands with "root" and "user" in addition to `#` and `$`:

> ```
> user $ emerge --search pdf
> ```
>
> …
>
> ```
> root # emerge --ask app-office/gnumeric
> ```
