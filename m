From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building nixpkgs.haskell.packages.ghcjs.distributive fails
Date: Tue, 12 Jun 2018 06:04:59 +0000
Message-ID: <41806.c396475605@nixpkgs.nixlore.dev>
In-Reply-To: <41806@nixpkgs.nixlore.dev>
References: <41806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41806#issuecomment-396475605
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.packages.ghcjs.ghcWithPackages (p: [p.transformers-compat])` currently fails with:

```
There are problems in package transformers-compat-0.5.1.4:
  dependency "base-4.10.1.0-DuxFDcnl7HKKK3wxhYafB1" doesn't exist
  dependency "transformers-0.5.2.0-HtEf5nV5vOXJgl7pipqNkj" doesn't exist
  dependency "ghc-prim-0.5.1.1-7UiAmegvHVuFzwVDFOv8fE" doesn't exist

The following packages are broken, either because they have a problem
listed above, or because they depend on a broken package.
transformers-compat-0.5.1.4
```

Something fishy with core libs indeed.
