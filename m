From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pandoc/pandoc-crossref on stable nixos
Date: Fri, 16 Nov 2018 22:06:22 +0000
Message-ID: <49875.c439543798@nixpkgs.nixlore.dev>
In-Reply-To: <49875@nixpkgs.nixlore.dev>
References: <49875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49875#issuecomment-439543798
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/lierdakil/pandoc-crossref/issues/199.
In the meantime you can just disable the test:
  ```
haskellPackages = haskellPackages.override {
    overrides = self: prev: with haskell.lib; {
      pandoc-crossref = dontCheck prev.pandoc-crossref;
    };
  };
```
