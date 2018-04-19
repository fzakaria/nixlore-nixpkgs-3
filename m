From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] musl-utils: init, group various utilities sometimes needed
Date: Thu, 19 Apr 2018 23:18:43 +0000
Message-ID: <39176.c382909797@nixpkgs.nixlore.dev>
In-Reply-To: <39176@nixpkgs.nixlore.dev>
References: <39176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39176#issuecomment-382909797
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be okay if needed as a stopgap measure, but I don't think this is the right way to go.

First, I would definitely prefer we use GNU's iconv if possible. But I definitely don't like introducing "musl-utils" for docbook when "iconv" should be provided by libiconv (which it does for Glibc and libSystem stdenvs). Importantly, I don't really like relying on Alpine Linux's sources. We definitely only want to package upstream sources- not from other distros.

Some notes on the progress of the NetBSD PR:
- libbsd will be replaced with libnbcompat which is much more portable. nbcompat should be a drop in replacement but some autotools stuff could trip up over it.
- iconv is available on NetBSD so we can always package that if GNU iconv doesn't work

If you can you should also test out ```netbsd.getent``` and ```netbsd.getconf```. I think it covers most common uses cases but getent has a lot of weird cases, some of which has been disabled (as a side note getent works out of the box on macOS, which is AFAICT is the first time anyone has packaged it for macOS).
