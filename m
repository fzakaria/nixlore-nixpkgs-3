From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add recurse overlay
Date: Thu, 19 Jul 2018 22:26:37 +0000
Message-ID: <43832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43832
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This moves all of the ```recurseIntoAttrs``` calls to the recurse.nix file. That overlay is applied after allPackages UNLESS you have config.dontRecurse set to true. This can significantly speed up ```nix-env -qa``` evaluation at the cost of less packages listed.

$ time nix-env -qa -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz >/dev/null
8.319 secs

$ time nix-env -qa -f https://github.com/matthewbauer/nixpkgs/archive/recurse-overlay.tar.gz --arg config '{dontRecurse=true;}' >/dev/null
3.805 secs

$ nix-env -qa -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz | wc -l
16284

$ nix-env -qa -f https://github.com/matthewbauer/nixpkgs/archive/recurse-overlay.tar.gz --arg config '{dontRecurse=true;}' | wc -l
7975

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43832
base-commit: 23aa0aa64c1868e89d67939992b61ce29252fafb
