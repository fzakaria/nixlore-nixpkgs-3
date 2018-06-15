From: "et4te" <et4te@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: don't build with kernel 4.14
Date: Fri, 15 Jun 2018 18:24:03 +0000
Message-ID: <36802.c397704666@nixpkgs.nixlore.dev>
In-Reply-To: <36802@nixpkgs.nixlore.dev>
References: <36802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36802#issuecomment-397704666
X-GitHub-Login: et4te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the workaround I used to get it to start building (still failing but for other reasons) was to add,

```nix
    nativeBuildInputs = kernel.moduleBuildDependencies;
```

Within `default.nix`, `stdenv.mkDerivation { ... }` of the relevant package.
