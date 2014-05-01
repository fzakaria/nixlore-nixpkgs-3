From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Thu, 01 May 2014 20:57:07 +0000
Message-ID: <2447.c41955983@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41955983
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But making it rely on /etc/zoneinfo breaks libc outside nixos.

On Thu, May 1, 2014 at 10:42 PM, wmertens notifications@github.com wrote:

> @lethalman https://github.com/lethalman it is already broken. This is
> on my Ubuntu box:
> $ strings /lib/x86_64-linux-gnu/libc.so.6|grep zoneinfo
> /usr/share/zoneinfo
> $ strings
> /nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/lib/libc.so.6|grep
> zoneinfo/nix/store/pdskwizjw8ar31hql2wjnnx6g0s6xc50-glibc-2.19/share/zoneinfo
> 
> As you can see, it hardcodes the zoneinfo to its derivation directory, and
> there's nothing there...
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41954435
> .

## 

www.debian.org - The Universal Operating System
