From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive's context program hangs on scanning of `/nix/store` dir
Date: Thu, 14 Apr 2016 05:44:12 +0000
Message-ID: <14463.c209772810@nixpkgs.nixlore.dev>
In-Reply-To: <14463@nixpkgs.nixlore.dev>
References: <14463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14463#issuecomment-209772810
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally found the solution as exposed by [pull/14681](https://github.com/NixOS/nixpkgs/pull/14681).

Reverted to state of [simple texmfcnf.lua patching](https://github.com/NixOS/nixpkgs/issues/14463#issuecomment-209740609) but added the following stream transform expression:

```
        -e "s,\(TEXMFLOCAL[ ]*=[ ]*\)[^\,]*,\1\"$out/share/texmf\",g" \
```

replacing the seemingly innocent expression:

```
TEXMFLOCAL      = texmflocal
```

by

```
TEXMFLOCAL      = "$out/share/texmf"
```

This `texmflocal` expression was initialized in the following way:

```
local texmflocal = resolvers.prefixes.selfautoparent();
texmflocal = string.gsub(texmflocal, "20%d%d$", "texmf-local");
```

which it would seems, performed the recursive upward search that
ended searching the `/nix/store` directory.
