From: "jefdaj" <jefdaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] r-modules: update CRAN, add Bioconductor data packages
Date: Wed, 23 Mar 2016 06:11:53 +0000
Message-ID: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main change is I added the Bioconductor Annotation and Experiment data repositories. Many of the currently "broken" Bioconductor packages just depend on them, so they can be un-broken soon!

I'm also writing a big shell script (see [here](https://gist.github.com/jefdaj/613bc2fca9a140159263) for current version) that will help test builds of the individual packages and mark them as broken/unbroken, but I think it's cleaner if I put that in a different PR once it's ready. For now, I just checked that rPackages evaluates using `nix-build test-evaluation.nix --dry-run`, and removed a few old packages from `default.nix` that were preventing it.

I also tweaked `generate-r-packages.R` to download using `wget` instead of `nix-prefetch-url` and removed the "s" in some `https://` repository urls because they were causing errors. If that's just my machine though, feel free to remove those changes!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14144
base-commit: bcb030a5a430ef6b2f4af848c5c146f054ed495f
