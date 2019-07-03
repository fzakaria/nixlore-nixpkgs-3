From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] nixos-version: Add lsb_release compatibility
Date: Wed, 03 Jul 2019 16:06:19 +0000
Message-ID: <23175.c508156746@nixpkgs.nixlore.dev>
In-Reply-To: <23175@nixpkgs.nixlore.dev>
References: <23175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23175#issuecomment-508156746
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Thanks for the feedback and linking the PRs.

> We should at least have it as a package.

Oh, I forgot that the `lsb-release` package is basically broken... :o

```
strace -e stat lsb_release -a
[...]
stat("/etc/lsb-release", 0x7ffdfb48b990) = -1 ENOENT (No such file or directory)
stat("/etc/redhat-release", 0x7ffdfb48b780) = -1 ENOENT (No such file or directory)
stat("/etc/debian_version", 0x7ffdfb48b2a0) = -1 ENOENT (No such file or directory)
LSB Version:	n/a
Distributor ID:	n/a
Description:	(none)
Release:	n/a
Codename:	n/a
```

In that case I would propose that we replace the current `lsb-release` package with the Bash script from this PR (I doubt that this package is useful on non-NixOS systems and would be surprised if it's still relevant). Then the tools that depend on `lsb_release` can use this package.

Does that sound like a good idea?

E.g. Debian apparently also uses a custom Python script: https://salsa.debian.org/debian/lsb/blob/debian/master/lsb_release
