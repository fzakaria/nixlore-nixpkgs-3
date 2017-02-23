From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sha1collisiondetection: unstable-2017-02-21 -> 1.0.1
Date: Thu, 23 Feb 2017 17:25:48 +0000
Message-ID: <23114.patch.9fbf32efd8dc@nixpkgs.nixlore.dev>
In-Reply-To: <23114@nixpkgs.nixlore.dev>
References: <23114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23114/commits/9fbf32efd8dc9dbd11dfc94f9f538d7c7cd4a668
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sha1collisiondetection/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/sha1collisiondetection/default.nix b/pkgs/tools/security/sha1collisiondetection/default.nix
index 3f0e99b1ab4c..36974c89fbdb 100644
--- a/pkgs/tools/security/sha1collisiondetection/default.nix
+++ b/pkgs/tools/security/sha1collisiondetection/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation  rec {
   pname = "sha1collisiondetection";
-  version = "2017-02-21";
-  name = "${pname}-unstable-${version}";
+  version = "1.0.1";
+  name = "${pname}-${version}";
 
   src = fetchFromGitHub {
     owner = "cr-marcstevens";
     repo = "${pname}";
-    rev = "40ccf5e3537ff6b2e5ceac5747f376a2ef430bec";
-    sha256 = "1k2qjarcx88ndc4yl8xnr1l3j74w1qacvyrhv4ms9hndy8lrsm0l";
+    rev = "development-v${version}";
+    sha256 = "2k2qjarcx88ndc4yl8xnr1l3j74w1qacvyrhv4ms9hndy8lrsm0l";
   };
 
   patchPhase = ''substituteInPlace Makefile --replace "shell arch" "uname -m"'';
