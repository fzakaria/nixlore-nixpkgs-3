From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages_ghc782, Darwin and dynamic linking
Date: Thu, 17 Apr 2014 09:40:16 +0000
Message-ID: <2280.c40697464@nixpkgs.nixlore.dev>
In-Reply-To: <2280@nixpkgs.nixlore.dev>
References: <2280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2280#issuecomment-40697464
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something doesn't look right. The build log says

```
Using haddock version 0.14.0 found on system at:
/nix/store/2vpzh5g4r9qq0189kd5cl5d2j26d5bvi-ghc-7.8.2/bin/haddock
```

..., but ghc 7.8.2 ships Haddock version 2.14.2! Can you please run

```
/nix/store/2vpzh5g4r9qq0189kd5cl5d2j26d5bvi-ghc-7.8.2/bin/haddock --version
```

manually to confirm its version number? 0.14.0 cannot be right. Does such a version even exist?
