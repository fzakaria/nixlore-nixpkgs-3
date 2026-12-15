From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq-core: 9.3.0 -> 9.3.1
Date: Tue, 15 Dec 2026 13:55:55 +0000
Message-ID: <602717.c7737344529@nixpkgs.nixlore.dev>
In-Reply-To: <602717@nixpkgs.nixlore.dev>
References: <602717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602717#issuecomment-7737344529
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215135555.73YTL2njoeaO_Qd5FWGLIwIdGvj77c-0gvXEeLvCJcM@z>

For the `rocqide-server` commit, nothing to say, lgtm. Building the derivation with both `rocq-core` 9.2 and 9.3 version work.

Do we want to also do the same for the `rocqide` derivation? (or should I open another PR?)
Since there doesn't seem to be new contributions to rocqide directly between 9.3 and 9.3.1, it's probably ok to do it in this PR?

```patch
diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
index cce313e96ab6..ea7a356a8895 100644
--- a/pkgs/development/rocq-modules/rocqide/default.nix
+++ b/pkgs/development/rocq-modules/rocqide/default.nix
@@ -30,8 +30,8 @@ mkRocqDerivation {
     in
     with lib.versions;
     lib.switch rocq-core.version [
-      (case (isEq "9.3") "9.3.0")
-      (case (isEq "9.2") "9.2.0")
+      (case (isEq "9.3") "9.3.1")
+      (case (isEq "9.2") "9.2.1")
       (case (isEq "9.1") "9.1.1")
       (case (isEq "9.0") "9.0.1")
     ] null;
@@ -43,8 +43,8 @@ mkRocqDerivation {
   release = {
     "9.0.1".sha256 = rocqPackages_9_0.rocq-core.src.hash;
     "9.1.1".sha256 = rocqPackages_9_1.rocq-core.src.hash;
-    "9.2.0".sha256 = rocqPackages_9_2.rocq-core.src.hash;
-    "9.3.0".sha256 = rocqPackages_9_3.rocq-core.src.hash;
+    "9.2.1".sha256 = rocqPackages_9_2.rocq-core.src.hash;
+    "9.3.1".sha256 = rocqPackages_9_3.rocq-core.src.hash;
   };
 
   postPatch = ''
````
