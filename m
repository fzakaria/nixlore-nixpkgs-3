From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] apery: correct updateScript to bump cargoHash
Date: Wed, 16 Dec 2026 19:27:22 +0000
Message-ID: <603374.patch.36ff69659621@nixpkgs.nixlore.dev>
In-Reply-To: <603374@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374/commits/36ff696596219b3f320929f43c61da895df8bae9
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater does not bump cargoHash
We can't simply use below

```
nix-update-script { extraArgs = [ "--version=branch" ]; };
```

Because it prefers WCSC30 over v2.1.0
---
 pkgs/by-name/ap/apery/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
index 2296301234a5..e465e8f2f2a7 100644
--- a/pkgs/by-name/ap/apery/package.nix
+++ b/pkgs/by-name/ap/apery/package.nix
@@ -3,7 +3,9 @@
   rustPlatform,
   fetchFromGitHub,
   fetchzip,
+  _experimental-update-script-combinators,
   unstableGitUpdater,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage {
@@ -53,10 +55,18 @@ rustPlatform.buildRustPackage {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "v";
-    branch = "master";
-  };
+  updateScript = _experimental-update-script-combinators.sequence [
+    (unstableGitUpdater {
+      # Avoid another format of released tag "WCSC30"
+      tagFormat = "v[0-9]*";
+      tagPrefix = "v";
+      branch = "master";
+    })
+    (nix-update-script {
+      # Updating `cargoHash`
+      extraArgs = [ "--version=skip" ];
+    })
+  ];
 
   meta = {
     description = "USI shogi engine";
