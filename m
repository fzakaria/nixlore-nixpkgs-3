From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] emacs-packages: Drop deprecated package sets
Date: Thu, 08 Aug 2019 12:47:32 +0000
Message-ID: <66301.c519503421@nixpkgs.nixlore.dev>
In-Reply-To: <66301@nixpkgs.nixlore.dev>
References: <66301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66301#issuecomment-519503421
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea (and simplicity) of dropping `emacsPackages` and renaming `emacsPackagesNg -> emacsPackages` in a single PR, but

- I see some `emacsPackages` vanishing without a trace from attrsets (e.g. `scalaMode*`) while their nix files are left in the working tree (I assume they just have different names in MELPA, but then this PR leaves garbage around),
- also, I think, there should be aliases for all the old names.
