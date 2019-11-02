From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tweak cross-compilation of some netbsd stuff
Date: Sat, 02 Nov 2019 23:22:53 +0000
Message-ID: <72639.c549089952@nixpkgs.nixlore.dev>
In-Reply-To: <72639@nixpkgs.nixlore.dev>
References: <72639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72639#issuecomment-549089952
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The testing strategy is to do:
```
nix-build -A netbsd.getent --arg crossSystem '(import <nixpkgs/lib>).systems.examples.musl64'
```
and see that it did not work before and now it works.
