From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Hunspell: add wrapper to include dictionaries
Date: Mon, 01 Feb 2016 17:58:22 +0000
Message-ID: <12752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12752
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hunspell could not find dictionaries, so this wrapper adds a way for Hunspell to find them.
Use like this:

``` nix
(hunspellWithDicts (with hunspellDicts; [en-us en-gb-ise]))
```

This does not affect the `hunspell` attribute which some packages (e.g firefox) depend on. This means (I think) that Hunspell can not find any system dictionaries in those packages.

One way would be to patch Hunspell to look at some place in the nix profile or `/run/current-system/sw/`, but that seems somewhat static as the dictionaries have to be in the system path. 

Any ideas how this can be solved?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12752
base-commit: 45c218f893d38f94cd62fc256117b9fb1a0d1749
