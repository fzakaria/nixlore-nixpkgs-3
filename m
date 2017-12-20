From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte-ng: don't run configure as part of autogen, since it runs w/o args
Date: Wed, 20 Dec 2017 21:16:44 +0000
Message-ID: <32910.r84899879@nixpkgs.nixlore.dev>
In-Reply-To: <32910@nixpkgs.nixlore.dev>
References: <32910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32910#pullrequestreview-84899879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
termite.cc:348:5: error: use of undeclared identifier 'errno'
    errno = 0;
    ^
termite.cc:350:10: error: use of undeclared identifier 'errno'
    if (!errno && id && id <= info->url_list.size() && !*end) {
         ^
2 errors generated.
make: *** [Makefile:36: termite] Error 1
builder for ‘/nix/store/k55y3bhn16nc4725xam54xnd760jzxcd-termite-13.drv’ failed with exit code 2
error: build of ‘/nix/store/k55y3bhn16nc4725xam54xnd760jzxcd-termite-13.drv’ failed
```
