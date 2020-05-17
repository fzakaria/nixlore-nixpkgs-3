From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg22: reproducible build
Date: Sun, 17 May 2020 20:51:32 +0000
Message-ID: <87908.c629858815@nixpkgs.nixlore.dev>
In-Reply-To: <87908@nixpkgs.nixlore.dev>
References: <87908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87908#issuecomment-629858815
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some more investigation, this actually caused by https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/tools/security/gnupg/22.nix#L40-L42, which leads to the timestamp in `doc\defsincdate` being erased, as the modification time of `doc\dirmngr.texi` becomes more recent and hence the cdoc/defsincdateurrent date leadoc/defsincdateks into the build.
This PR works only, because it updates `doc\defsincdate` after the patch phase(s) and a simple `touch doc/defsincdate` will do the trick while keeping the original timestamp provided from upstream, hence updated the PR.
`nix hash-path result` should now return
```
sha256-XHquyKgPcDEANtboM/rSyY2pCdYigI+eyHoxeFUmMJw=
```
for
```
result -> /nix/store/6xy2vh6z6ssajs0bw6dhxwm676y6dsq1-gnupg-2.2.19
```
