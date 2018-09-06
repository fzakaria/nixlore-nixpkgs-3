From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Thu, 06 Sep 2018 06:05:45 +0000
Message-ID: <46103.c418975337@nixpkgs.nixlore.dev>
In-Reply-To: <46103@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#issuecomment-418975337
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've no idea where the `broken = true` and the `tensorflow-mnist-input-data = null` override in:

```
"tensorflow-mnist" = 
  ...
       broken = true;
     }) {tensorflow-mnist-input-data = null;};
```

are coming from. `tensorflow-mnist` is not mentioned in [configuration-hackage2nix.yaml](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-hackage2nix.yaml) nor in [cabal2nix](https://github.com/NixOS/cabal2nix).
