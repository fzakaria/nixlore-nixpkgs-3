From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Thu, 27 Aug 2015 19:24:55 +0000
Message-ID: <7701.c135529522@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-135529522
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I took a look at this last week (branch at https://github.com/dezgeg/nixpkgs/commits/multiple-outputs-v2) and while the merge conflicts were indeed pretty bad, this isn't a totally lost cause (it does boot in Virtualbox for me, and at least `closures.{smallContainer,xfce,ec2}` can be built). Off the top of my head, these are the breakages I noticed:
- udev can't find it's rules provided by the package (see commit msg of https://github.com/dezgeg/nixpkgs/commit/04bd57b7d21ab041f47c55a3d5d80aab5fafa550 for details). This probably explains the problems mounting filesystems.
- some KDE/Qt packages can't locate PCRE
- gcj fails to build due to cycles between outputs
- libsodium doesn't compile on ARM (linking fails due to bad relocation)
- cross compilation is totally broken; the cross GCC fails to build
