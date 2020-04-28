From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: remove GHC from the runtime closure (2.4GB -> 180MB)
Date: Tue, 28 Apr 2020 13:18:04 +0000
Message-ID: <86194.c620601179@nixpkgs.nixlore.dev>
In-Reply-To: <86194@nixpkgs.nixlore.dev>
References: <86194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86194#issuecomment-620601179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn!! That works :)

```
$ nix-store --query --references $(nix-build -A pandoc)
/nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30
/nix/store/1cygbkyil4flvw8q1fpxn6m783xkxbdq-libffi-3.3
/nix/store/3hkj53lkmaz332zv7kcap0rlr5g6vich-gmp-6.2.0
/nix/store/awhwwn281352fd8y51m2xj6qrcmnjvrc-lua-5.3.5
/nix/store/hk87010wz87bqvg5az5vzpsxhq9bl9ky-zlib-1.2.11
/nix/store/rqklxa2ang8rrnr7q819yd9h7gbld0nd-pandoc-2.9.1.1-data
/nix/store/jj8ynqmkl1yy4qwayq3n6fhaq3h2k47c-pandoc-2.9.1.1
```
