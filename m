From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trivial-builders: disallow sub in requireFile
Date: Wed, 27 Jun 2018 01:51:28 +0000
Message-ID: <42637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42637
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requireFile call was being substituted from the binary cache. We
do not want this to happen as the user needs to download the file
themselves.

*Note* that there is stil an issue where nix-serve can provide these files if you request them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42637
base-commit: 978397d358ba94791bef736f19d3171a13bc03dc
