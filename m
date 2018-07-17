From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add recurseOnHydra function
Date: Tue, 17 Jul 2018 15:15:24 +0000
Message-ID: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This has similar behavior to recurseIntoAttrs. The main difference is
that nix-env -qa will not find the attributes. These attribute sets will be built
on Hydra but not listed on nix-env -qa. Most of the time this is what
is actually wanted. On the downside they become less discoverable
in ```nix-env -qa``` output.

This will significantly improve times to run ‘nix-env -qa’.

$ time nix-env -qa -f before >/dev/null
8.319 secs

$ time nix-env -qa -f after >/dev/null
3.805 secs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43670
base-commit: 76e42081c859cf339e41af6577df8c4bbdb9c3de
