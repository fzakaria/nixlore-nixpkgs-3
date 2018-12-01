From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages does not properly install aeson
Date: Sat, 01 Dec 2018 22:25:49 +0000
Message-ID: <51227.c443463422@nixpkgs.nixlore.dev>
In-Reply-To: <51227@nixpkgs.nixlore.dev>
References: <51227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51227#issuecomment-443463422
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p "haskellPackages.ghcWithPackages (ps: [ps.aeson])" --run "ghc-pkg list aeson"
/nix/store/dcckbvdwrakkydrnrhdaz2hj4a5r3mpk-ghc-8.4.3-with-packages/lib/ghc-8.4.3/package.conf.d
    aeson-1.3.1.1
```

on 

```
$ nixos-version 
18.09.1420.5d4a1a3897e (Jellyfish)
```

try passing `--pure` to nix-shell, maybe your environment is interfering.
