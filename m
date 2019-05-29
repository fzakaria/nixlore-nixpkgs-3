From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add a callNode2nix similar to callCabal2nix
Date: Wed, 29 May 2019 14:13:59 +0000
Message-ID: <62219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62219
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to package https://github.com/iamcco/markdown-preview.nvim (tried another preview plugin before but it would show an empty preview ;s ). This one relies on node packages so I've dived into the node ecosystem (also because I would be interested in fetching node packages for coc.nvim ).

My understanding (since the doc is so short: https://nixos.org/nixpkgs/manual/#node.js-packages) is that one needs to write a generate.sh and pkgs.json  (taking pkgs/development/web/remarkjs/ as an example) and calling generate.sh will generate nodepkgs.nix node-env.nix.

My question is then:
- can I just skip the previous steps and do node.withPackages(p: [] ) ?
- would it be possible to add a callNode2nix as callCabal2nix ? this would allow to alleviate some workload and generate the code from the source pacakges.json instead of providing ours ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62219
