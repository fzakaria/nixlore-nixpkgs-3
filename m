From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix `services.redshift.provider` backwards-incompatibility
Date: Sun, 15 Sep 2019 16:32:45 +0000
Message-ID: <68852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68852
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See https://github.com/NixOS/nixpkgs/pull/64309#issuecomment-531566170

I also moved the renames from `rename.nix` to the redshift module, see https://github.com/NixOS/nixpkgs/pull/61570

###### Things done

- [x] Checked that setting `services.redshift.provider` properly sets `location.provider` while emitting a rename warning.

Ping @eadwu @turboMaCk 

This needs to be backported to 19.09

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68852
base-commit: c281e68e9f1dd8621447b6d6034bc49b0da6abb7
