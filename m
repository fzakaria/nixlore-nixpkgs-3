From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adlplug: 1.0.0-beta.5 -> 1.0.0
Date: Sat, 16 Mar 2019 06:08:24 +0000
Message-ID: <57744.patch.47ea1dee0442@nixpkgs.nixlore.dev>
In-Reply-To: <57744@nixpkgs.nixlore.dev>
References: <57744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57744/commits/47ea1dee044226199126c984e42fefef1c90bbd1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/adlplug/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/adlplug/default.nix b/pkgs/applications/audio/adlplug/default.nix
index 35c7d316dd16..5872f53d75dc 100644
--- a/pkgs/applications/audio/adlplug/default.nix
+++ b/pkgs/applications/audio/adlplug/default.nix
@@ -4,14 +4,14 @@
 , pname ? "ADLplug" }:
 
 stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
-  version = "v1.0.0-beta.5";
+  inherit pname;
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "jpcima";
     repo = "ADLplug";
-    rev = version;
-    sha256 = "1f8v61nv33xwpzmmk38dkr3fvm2j2xf0a74agxnl9p1yvy3a9w3s";
+    rev = "v${version}";
+    sha256 = "1rpd7v1rx74cv7nhs70ah0bly314rjzj70cp30mvhns2hzk66s3c";
     fetchSubmodules = true;
   };
 
