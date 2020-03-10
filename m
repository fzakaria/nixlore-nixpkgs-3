From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/generators: Add toINI option for duplicate keys
Date: Tue, 10 Mar 2020 01:45:15 +0000
Message-ID: <82208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82208
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Sometimes INI parsers use [duplicate keys](https://en.wikipedia.org/wiki/INI_file#Duplicate_names) for setting multiple values. This PR adds support for this via a `listsAsDuplicateKeys` parameter to `generators.toINI`. This can then be used by https://github.com/NixOS/nixpkgs/pull/81940

Ping @Profpatsch @aanderse

###### Things done

- [x] Added a test case for this new functionality
- [x] Ran `nix-build lib/tests/release.nix` successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82208
base-commit: 320334aee7f64b85c7ef4a6c508f51dd182151fa
