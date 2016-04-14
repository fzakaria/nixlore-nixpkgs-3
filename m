From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive's context program hangs on scanning of `/nix/store` dir
Date: Thu, 14 Apr 2016 03:41:56 +0000
Message-ID: <14463.c209742910@nixpkgs.nixlore.dev>
In-Reply-To: <14463@nixpkgs.nixlore.dev>
References: <14463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14463#issuecomment-209742910
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that reverting back to straight , I can see that `./share/texmf-var` was not present
either which exclude the patching of `texmfcnf.lua` as the cause of this disappearance.

```
$ ls -la $(dirname $(dirname `which context`))/share
total 20
dr-xr-xr-x  5 root nixbld 4096 Dec 31  1969 .
dr-xr-xr-x  4 root nixbld 4096 Dec 31  1969 ..
dr-xr-xr-x  2 root nixbld 4096 Dec 31  1969 info
dr-xr-xr-x  2 root nixbld 4096 Dec 31  1969 man
dr-xr-xr-x 12 root nixbld 4096 Dec 31  1969 texmf
```
