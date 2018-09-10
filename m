From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why was `safe-money` renamed to `safe-money_0_7`?
Date: Mon, 10 Sep 2018 09:13:04 +0000
Message-ID: <46467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46467
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In commit https://github.com/NixOS/nixpkgs/commit/cd35b1cc9c48d2c3b008d14e1bb32823980e4dcd#diff-e4ed6fefa9564bfd27ee249e42e145e2R177732  `safe-money-0.7` was added to the hackage package set, which
splits up  `safe-money` into `safe-money, safe-money-{aeson,cereal,serialise,xmlbf}`


However, instead of updating the hash of the original `safe-money` derivation,
a new derivation was introduced named `safe-money_0_7` and  all the packages
`safe-money-*` now wrongly depend on `safe-money` instead of `safe-money_0_7`, breaking the builds.

I'm not very familiar with the whole `hackage2nix` tooling, so I'm wonderng why it created
a new `safe-money_0_7` package instead of updating the existing one?  And how would I make `hackage2nix` update the original `safe-money` package, instead of creating a new derivation name?


CC @peti 


This is currently blocking https://github.com/NixOS/nixpkgs/issues/45960

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46467
