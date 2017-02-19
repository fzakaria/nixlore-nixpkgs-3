From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustPackage: fix deprecated use of registry.index config key
Date: Sun, 19 Feb 2017 06:59:42 +0000
Message-ID: <22987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22987
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://github.com/rust-lang/cargo/commit/8214bb953dee7f529747ce69ff81fe294259a6a0
for the cargo commit which deprecated the registry.index key, and
implements this as a replacement. This gets rid of the error message

warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future

I tested by faking a depsSha256 for a package using buildRustPackage, rebuilding, and verifying that 
1) the warning goes away
2) it still doesn't talk to crates.io (i.e. I didn't break it)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22987
base-commit: 6d6cf3f24acce7ef4dc541c797ad23e70889883b
