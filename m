From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Fix running lib.overrideDerivation on the kernel
Date: Wed, 22 Jan 2014 01:11:06 +0000
Message-ID: <1566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1566
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we ran lib.overrideDerivation on the kernel derivation to override the way
it's built, it wouldn't keep the 'features' attribute, so the modified kernel
wouldn't work on NixOS because there are other expressions that look into that
attribute.

We fix this by adding the 'features' attr to the 'passthru' attr. When
lib.overrideDerivation gets called on a derivation, the attributes in 'passthru'
automatically get added to the new (returned) derivation. This way 'features'
will also be available on overriden derivations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1566
base-commit: d18bc25b95eace4e090771d3e99834157aa32bb2
