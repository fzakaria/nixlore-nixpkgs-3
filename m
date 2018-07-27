From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] make-derivation: install all outputs
Date: Fri, 27 Jul 2018 23:36:57 +0000
Message-ID: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This confuses users too much and the old behavior to me seems
to have very little benefit. Since it only effect “declarative” installation,
it doesn’t seem helpful to not give every output available. In this case, users
want what would normally be included in the /zlib/ package, not just
one output. Individual packages can still specify what outputs to install
with ```meta.outputsToInstall```.

Fixes #44144
Fixes #24717

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44168
base-commit: e7581c2976e335cee38ab712dadac50e0a3a3fc0
