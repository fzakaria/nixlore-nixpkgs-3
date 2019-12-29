From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: `set -u` everywhere
Date: Sun, 29 Dec 2019 18:04:59 +0000
Message-ID: <72347.c569528527@nixpkgs.nixlore.dev>
In-Reply-To: <72347@nixpkgs.nixlore.dev>
References: <72347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72347#issuecomment-569528527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it appears this is not enough. For example `wrapPython` setup hook is running with `+o nounset`: https://github.com/NixOS/nixpkgs/commit/a6bb2ede232940a96150da7207a3ecd15eb6328c#commitcomment-36605469

In fact, when I comment out

https://github.com/NixOS/nixpkgs/blob/4c7a9a0a88ea6e8efe43661f215e0c5d32504f2e/pkgs/stdenv/generic/setup.sh#L1307-L1308

and try to build `python3.pkgs.setuptools`, it fails on trying to build `xz`:

```
/nix/store/aknix5zw9cj7hd1m3h1d6nnmncl1vkvn-multiple-outputs.sh: line 55: shareDocName: unbound variable
```
