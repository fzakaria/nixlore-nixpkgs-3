From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override zlib with .extend overlay
Date: Sat, 04 Mar 2023 15:45:17 +0000
Message-ID: <61682.c1454782051@nixpkgs.nixlore.dev>
In-Reply-To: <61682@nixpkgs.nixlore.dev>
References: <61682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61682#issuecomment-1454782051
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks fixed

```sh
$ nix-build --no-link -E '((import ./. {}).extend (final: previous: { zlib = 1; })).zlib'
error: expression does not evaluate to a derivation (or a set or list of those)
$ nix-build --no-link -E '((import ./. {}).extend (final: previous: { zlib = previous.zlib; })).zlib'
/nix/store/mg9l7phyhvi16p9g8g3g8fbyj4mr79gq-zlib-1.2.13
```
