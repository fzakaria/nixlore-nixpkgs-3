From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine does not build on darwin
Date: Tue, 12 Mar 2019 21:03:10 +0000
Message-ID: <36932.c472179951@nixpkgs.nixlore.dev>
In-Reply-To: <36932@nixpkgs.nixlore.dev>
References: <36932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36932#issuecomment-472179951
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn 
I'm waiting for #56744 to be merged first, it will still require some fixing on top of that to get qtwebengine working. Meanwhile you can use my existing fix:

```
nix-env -f https://github.com/veprbl/nixpkgs/archive/b7b1540a430d88026ac11d3df356652cde0cb2c3.tar.gz -iA anki
```

Or, if you need it to use it declaratively in your config, you could use
```nix
(import (builtins.fetchTarball https://github.com/veprbl/nixpkgs/archive/b7b1540a430d88026ac11d3df356652cde0cb2c3.tar.gz) {}).anki
```
