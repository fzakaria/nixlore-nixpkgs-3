From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Thu, 01 May 2014 20:42:51 +0000
Message-ID: <2447.c41954435@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41954435
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman it is already broken. This is on my Ubuntu box:
$ strings /lib/x86_64-linux-gnu/libc.so.6|grep zoneinfo
/usr/share/zoneinfo
$ strings /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/libc.so.6|grep zoneinfo
/nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/share/zoneinfo

As you can see, it hardcodes the zoneinfo to its derivation directory, and there's nothing there...
