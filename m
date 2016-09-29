From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plan9port build broken on non-nixos
Date: Thu, 29 Sep 2016 07:46:29 +0000
Message-ID: <19055.c250394929@nixpkgs.nixlore.dev>
In-Reply-To: <19055@nixpkgs.nixlore.dev>
References: <19055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19055#issuecomment-250394929
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the plan 9 supplied INSTALL file, there is a line

``` sh
PLAN9=`pwd` export PLAN9
PATH=/bin:/usr/bin:$PLAN9/bin:$PATH export PATH
```

I wonder if you change that (e.g. make a patch and add it to the patches in the plan9port/default.nix), will that fix this problem?
