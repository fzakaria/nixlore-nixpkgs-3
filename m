From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Export & Compare NixOS configurations.
Date: Mon, 30 Mar 2015 20:21:09 +0000
Message-ID: <7092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7092
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem raised by multiple users, almost since the beginning of the module system, is that there is no way to reproduce a configuration once it has been compiled, and it is hard to distinguish the differences between 2 NixOS generations.

To address these problems have to handle the following issues:
- Distinguish between external / internal modules.
- Make a copy of all external modules used during the generation of the configuration.
- Make these modules reusable even after the relocation in the Nix store.
- Catch failures caused by the strictness of the evaluation of mandatory default values.
- Generate a configuration file which summarizes the all user-defined option definitions.
- Provide a CLI to diff the user-defined option definitions of different generations.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7092
