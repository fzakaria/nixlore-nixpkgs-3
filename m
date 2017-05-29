From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustPackage: inherit preUnpack
Date: Mon, 29 May 2017 09:51:51 +0000
Message-ID: <26206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26206
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When a preUnpack phase is provided for a rust package, it's generally needed by fetch-cargo-deps too in order to reach the Cargo.toml file in the unpacked archive. This changes makes fetchcargo inherit the preUnpack from the package it's being called for. I'm not sure if postUnpack is needed or useful. Opinions?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26206
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
