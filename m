From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: explain assert condition -> package != null;
Date: Fri, 08 Jun 2018 07:16:58 +0000
Message-ID: <41650.c395671582@nixpkgs.nixlore.dev>
In-Reply-To: <41650@nixpkgs.nixlore.dev>
References: <41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41650#issuecomment-395671582
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`e1 -> e2` is `if e1 then e2 else True`
And `e1; e2` is `if e1 then e2 else False`

They are both are `if ... then ... else ...` structures, that is why they look they are the same thing, interchangeable, but different notation, I thought one of them (the `->`) is legacy, since not in the documentation.

```nix
{ enableFeature ? false, package ? null
}:

assert enableFeature -> package !=null;

stdenv.mkDerivation rec {}
```

is:
```haskell
if (if enableFeature then package !=null else True)
  then stdenv.mkDerivation rec {}
  else False
```
