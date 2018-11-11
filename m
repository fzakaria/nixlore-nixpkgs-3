From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.1 -> 6.1-20181027
Date: Sun, 11 Nov 2018 03:19:36 +0000
Message-ID: <49859.c437640369@nixpkgs.nixlore.dev>
In-Reply-To: <49859@nixpkgs.nixlore.dev>
References: <49859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49859#issuecomment-437640369
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b - Yeah, I tried to apply just that patch, but the ncurses patches have a `Prereq:` line that prevents them from being applied out-of-order, and forcing it with `patchFlags = "-p1 -f";` doesn't help due to actual patch conflicts.  Given that, I think there's a few options:

1. Apply all 11 patches between 6.1 and the fixed version (see below)
2. Given that we're already applying a bunch of patches, bump to the latest version (there are 37 total patches between 6.1 and the version in this PR).
3. Try to backport the specific security fixes in a custom patch. I'm less confident in this approach, given the potential impact, so I'd prefer to avoid this one, but it's an option.

The 11 patches that we'd need to apply are:
```
ncurses-6.1-20180129.patch.gz                                                                                                                                                      
ncurses-6.1-20180203.patch.gz
ncurses-6.1-20180210.patch.gz
ncurses-6.1-20180217.patch.gz
ncurses-6.1-20180224.patch.gz
ncurses-6.1-20180303.patch.gz
ncurses-6.1-20180317.patch.gz
ncurses-6.1-20180324.patch.gz
ncurses-6.1-20180331.patch.gz
ncurses-6.1-20180407.patch.gz
ncurses-6.1-20180414.patch.gz
```
