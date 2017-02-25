From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] nixos-version: Add lsb_release compatibility
Date: Sat, 25 Feb 2017 21:56:12 +0000
Message-ID: <23175.c282515345@nixpkgs.nixlore.dev>
In-Reply-To: <23175@nixpkgs.nixlore.dev>
References: <23175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23175#issuecomment-282515345
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Fixed the capitalization, thanks :smile:

Currently this requires #23190 but it could be done without that PR as well (just thought it would make more sense to add `VERSION_CODENAME` (must be lower-case anyway, according to the [specification](https://www.freedesktop.org/software/systemd/man/os-release.html)) to `/etc/os-release`).

Since the [`lsb_release` specification](http://refspecs.linuxfoundation.org/LSB_5.0.0/LSB-Core-generic/LSB-Core-generic/lsbrelease.html) says: "This specification assigns no meaning to the value of the string, the contents are at the discretion of the distribution provider." we could theoretically do whatever we want, but sticking to the Debian output sounds like a good idea.
