From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototypejs: Init at 1.7.3.0
Date: Sat, 04 Aug 2018 08:41:07 +0000
Message-ID: <44428.c410434368@nixpkgs.nixlore.dev>
In-Reply-To: <44428@nixpkgs.nixlore.dev>
References: <44428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44428#issuecomment-410434368
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're not really building but just downloading a single file here, an alternative is to use `fetchurl` as a derivation directly:

```
{ stdenv, fetchurl, ... }:
let
  version = "1.7.3.0";
in
  fetchurl {
    name = "prototypejs-${version}.js";
    url = "https://ajax.googleapis.com/ajax/libs/prototype/${version}/prototype.js";
    sha256 = "...";
    meta = with stdenv.lib; { ... };
  }
```

Building this puts the downloaded file directly in the nix store under `name`. Just showing you this so you know about it. The way you did it is fine as well.
