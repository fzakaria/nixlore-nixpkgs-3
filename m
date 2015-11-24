From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Expose minimum required Nix version.
Date: Tue, 24 Nov 2015 19:12:06 +0000
Message-ID: <11250.patch.ab7c1f78a26b@nixpkgs.nixlore.dev>
In-Reply-To: <11250@nixpkgs.nixlore.dev>
References: <11250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11250/commits/ab7c1f78a26b760fbbe51175b5009bfd6ac8c371
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix                     | 2 +-
 minver.nix                      | 1 +
 pkgs/top-level/all-packages.nix | 3 +++
 3 files changed, 5 insertions(+), 1 deletion(-)
 create mode 100644 minver.nix

diff --git a/default.nix b/default.nix
index e2227b13bbb6..87cb253aded9 100644
--- a/default.nix
+++ b/default.nix
@@ -1,4 +1,4 @@
-let requiredVersion = "1.10"; in
+let requiredVersion = import ./minver.nix; in
 
 if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
 
diff --git a/minver.nix b/minver.nix
new file mode 100644
index 000000000000..2bb3ca6cd832
--- /dev/null
+++ b/minver.nix
@@ -0,0 +1 @@
+"1.10"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04e1542af8cc..5b23081316da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29,9 +29,12 @@
 
 , crossSystem ? null
 , platform ? null
+, minver ? null
 }:
 
 
+if minver == true then import ../../minver.nix
+else
 let config_ = config; platform_ = platform; in # rename the function arguments
 
 let
