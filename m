From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/50] gnuradio.plugins.rds: use appropriate src for gnuradio version
Date: Sun, 05 Apr 2020 21:49:11 +0000
Message-ID: <84401.patch.bf442148553a@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/bf442148553a226ce1065876221d6b632f3c6400
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/plugins/rds.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/plugins/rds.nix b/pkgs/applications/radio/gnuradio/plugins/rds.nix
index e57d6745f27f..2d54cf05573c 100644
--- a/pkgs/applications/radio/gnuradio/plugins/rds.nix
+++ b/pkgs/applications/radio/gnuradio/plugins/rds.nix
@@ -12,15 +12,24 @@
 
 assert pythonSupport -> python != null && swig != null;
 
+let
+  version = if gnuradio.branch == "3.7" then "1.1.0" else "3.8.0";
+  src_hash = if gnuradio.branch == "3.7" then
+   "0jkzchvw0ivcxsjhi1h0mf7k13araxf5m4wi5v9xdgqxvipjzqfy"
+  else # if gnuradio.branch == "3.8" then
+   "16k3zl8vc2rpkc9mhd7xbk2705knxzc3j8j0iqvb58wvxlk8n8pv"
+  ;
+in
+
 stdenv.mkDerivation rec {
   pname = "gr-rds";
-  version = "1.1.0";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "bastibl";
     repo = "gr-rds";
     rev = "v${version}";
-    sha256 = "0jkzchvw0ivcxsjhi1h0mf7k13araxf5m4wi5v9xdgqxvipjzqfy";
+    sha256 = src_hash;
   };
 
   nativeBuildInputs = [
