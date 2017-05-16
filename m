From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fontconfig config/cache derivation for when fonts are required during build-time
Date: Tue, 16 May 2017 14:09:29 +0000
Message-ID: <25828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25828
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using Nix to generate some plots using matplotlib. Matplotlib requires a fontconfig cache but none is available during a `nix-build`. There is a `fontconfig` module that generates the proper files. Perhaps we can use that code in a separate derivation for building a configuration and cache when one is needed?

Edit:

Now I see we have
```
  makeFontsConf = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
    callPackage ../development/libraries/fontconfig/make-fonts-conf.nix {
      inherit fontconfig fontDirectories;
    };

  makeFontsCache = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
    callPackage ../development/libraries/fontconfig/make-fonts-cache.nix {
      inherit fontconfig fontDirectories;
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25828
