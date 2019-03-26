From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-packages: try `with`ing spliced packages.
Date: Tue, 26 Mar 2019 04:42:12 +0000
Message-ID: <58327.patch.b052b741f468@nixpkgs.nixlore.dev>
In-Reply-To: <58327@nixpkgs.nixlore.dev>
References: <58327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58327/commits/b052b741f4682e9872fbe9cb9086e11495e80006
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an experiment. On one hand, it should unbreak some cross things,
on the other, if `inherit` is used for things other than overriding it
will lead to "doubly spliced" packages, which is an insane mess.
---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d283c73ffc75..e4fdc662838e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8,7 +8,11 @@
 { lib, noSysDirs, config, overlays }:
 res: pkgs: super:
 
-with pkgs;
+# Using `__splicedPackages` makes simple overriding not mess up cross.
+# We'd really like to get rid of splicing and `__splicedPackages` should
+# remain thought of as an unstable attribute. But this makes the status
+# quo more tolerable.
+with pkgs.__splicedPackages;
 
 let
   self =
