From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Use the more conventional version scheme and fix it only in src
Date: Sun, 28 Jul 2019 06:18:01 +0000
Message-ID: <65492.patch.1427b963ee73@nixpkgs.nixlore.dev>
In-Reply-To: <65492@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492/commits/1427b963ee7341d3832e6da9fd5a283dceffe851
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/feedreaders/castget/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
index 2b5a455d8966..1897abebec43 100644
--- a/pkgs/applications/networking/feedreaders/castget/default.nix
+++ b/pkgs/applications/networking/feedreaders/castget/default.nix
@@ -10,12 +10,14 @@
 
 stdenv.mkDerivation rec {
   pname = "castget";
-  version = "1_2_4";
+  version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "mlj";
     repo = pname;
-    rev = "rel_${version}";
+    # Upstream uses `_` instead of `.` for the version, let's hope it will
+    # change in the next release
+    rev = "rel_${lib.replaceStrings ["."] ["_"] version}";
     sha256 = "1pfrjmsikv35cc0praxgim26zq4r7dfp1pkn6n9fz3fm73gxylyv";
   };
   prePatch = ''
