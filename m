From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC is too big
Date: Sat, 23 Jan 2016 15:40:59 +0000
Message-ID: <8390.c174194572@nixpkgs.nixlore.dev>
In-Reply-To: <8390@nixpkgs.nixlore.dev>
References: <8390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8390#issuecomment-174194572
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If people are deploying binaries on a server it's best to use `enableSharedExecutables = false;` to avoid pulling in the 1G dependency.

With shared being the default maybe we should split out at least the .so files to avoid having that extra 1G by accident on servers.

A preliminary test [1] shows a lib/rest split works but I don't have the resources on my small laptop to test the full package set.

[1]
https://github.com/teh/nixpkgs/commit/45f28138a039c70a6b1cf23249bb2c6e65cc4239
