From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Sun, 29 Apr 2018 14:00:18 +0000
Message-ID: <39506.c385253481@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-385253481
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the following fails:

```
$ nix-build --no-out-link -E 'let pkgs = import ./. {}; in pkgs.strongswan.override {curl = pkgs.curl.override {sslSupport = false; gnutlsSupport = true;};}'
...
checking for ldns/ldns.h... no
configure: error: UNBOUND header ldns/ldns.h not found!
```

I'm trying to get the strongswan gcrypt plugin to work on the [strongswan-curl-gcrypt](https://github.com/LumiGuide/nixpkgs/tree/strongswan-curl-gcrypt) branch but I'm failing so far:

```
$ nix-build --no-out-link -E 'let pkgs = import ./. {}; in pkgs.strongswan.override {enableGCrypt = true;}'
...
checking for gcry_control in -lgcrypt... no
configure: error: gcrypt library not found
```

Maybe it's better for now to go with your first commit (93031e5be306609176ba3efab65f964450fedf19) and fix the gcrypt situation later...
