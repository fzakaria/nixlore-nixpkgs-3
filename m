From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 18 Feb 2020 09:35:10 +0000
Message-ID: <76653.c587365690@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-587365690
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed this though I am not sure it is the correct way to do it. At the moment if I want to install the experimental version of agda stdlib I need to do the following:

```
standard-library = (callPackage ../../nixpkgs/pkgs/development/libraries/agda/standard-library/1.2.nix {
  inherit (pkgs.haskellPackages) ghcWithPackages;
}).overrideAttrs (old: {
  version = "experimental";
  src = fetchFromGitHub {
    owner = "agda";
    repo = "agda-stdlib";
    rev = "experimental";
    sha256 = "0rkb1x2h8z1v3n350pjlb15qyf9iw4qhwnpanbyvzhvd59qly1gz";
  };
});
```

What would you think about a compromise where there is a builder derivation with the overrides and then this is instantiated a few times to make `package_version` derivations? This allows easy overrides but keeps the mess outside of top-level packages?
