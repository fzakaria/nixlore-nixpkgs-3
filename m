From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-generate-from-cpan: large refactor
Date: Thu, 19 Nov 2015 04:46:45 +0000
Message-ID: <10768.c157950082@nixpkgs.nixlore.dev>
In-Reply-To: <10768@nixpkgs.nixlore.dev>
References: <10768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10768#issuecomment-157950082
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee Attribute names shouldn't need to be disambiguated if you just put them in quotes. For example:

```
"if" = buildPerlPackage {
...
```

This is the approach taken by haskellPackages, among others: https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/development/haskell-modules/hackage-packages.nix
