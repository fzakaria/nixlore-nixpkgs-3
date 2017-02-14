From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: support Haskell Program Coverage (HPC)
Date: Tue, 14 Feb 2017 15:34:13 +0000
Message-ID: <22797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22797
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I would like to create [HPC](https://wiki.haskell.org/Haskell_program_coverage) reports for my Haskell packages. It would be handy to have built-in support for this in nixpkgs. This patch is a first attempt. 

I added a function to enable the generation of a HPC report. For example:

```nix
  pkgs.haskell.lib.doCoverage drv
```

will create a HPC report of the Haskell package `drv` in the directory: `$out/share/hpc`

Regarding the implementation, I could replace the:

```nix
optional doCoverage "--enable-coverage"
```

with the more consistent:

```nix
enableFeature doCoverage "coverage"
```

However that will produce the empty string by default which will generate a mass rebuild of the Haskell packages. Please let me know if you prefer the more consistent approach using `enableFeature`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22797
base-commit: c5c43802056ca8babe08d520a3ac9607c6f9f6ff
