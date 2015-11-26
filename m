From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Expose minimum required Nix version.
Date: Thu, 26 Nov 2015 03:07:24 +0000
Message-ID: <11272.patch.31a20f38acd9@nixpkgs.nixlore.dev>
In-Reply-To: <11272@nixpkgs.nixlore.dev>
References: <11272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11272/commits/31a20f38acd9ead7b780120755536286ebf28159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix    | 2 +-
 lib/minver.nix | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)
 create mode 100644 lib/minver.nix

diff --git a/default.nix b/default.nix
index e2227b13bbb6..12c3cf876186 100644
--- a/default.nix
+++ b/default.nix
@@ -1,4 +1,4 @@
-let requiredVersion = "1.10"; in
+let requiredVersion = import ./lib/minver.nix; in
 
 if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
 
diff --git a/lib/minver.nix b/lib/minver.nix
new file mode 100644
index 000000000000..4f448266d06a
--- /dev/null
+++ b/lib/minver.nix
@@ -0,0 +1,2 @@
+# Expose the minimum required version for evaluating Nixpkgs
+"1.10"
