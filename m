From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv dns broken when hosts resolv.conf is a symlink
Date: Sat, 13 Jul 2019 09:11:25 +0000
Message-ID: <59086.c511105329@nixpkgs.nixlore.dev>
In-Reply-To: <59086@nixpkgs.nixlore.dev>
References: <59086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59086#issuecomment-511105329
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `/etc/zoneinfo` and `/etc/localtime` are broken as well, though less critical for my purposes.

My stop-gap solution was/is to change this https://github.com/NixOS/nixpkgs/blob/5e5e57c5728722450091160b2b0dbf53a311b230/pkgs/build-support/build-fhs-userenv/env.nix#L87 line and hard code the correct (as in correct on my system) path there.
Obviously not a good solution to the general problem.
