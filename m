From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby: Fix build on systems with store optimisation
Date: Thu, 25 Sep 2014 18:20:30 +0000
Message-ID: <4273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4273
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #4266.  Though I haven't tested this beyond verifying that the ruby expressions build now.

This seems like an awful hack to me.  I think a better solution would be to remove the -d option in https://github.com/NixOS/nixpkgs/blob/52d9c93abef582cfa32d94397aa86f0aa169917c/pkgs/stdenv/generic/setup.sh#L464 as suggested by @wmertens.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4273
base-commit: 71c34a45e18daa0d09b471fa616613ce6ec2c397
