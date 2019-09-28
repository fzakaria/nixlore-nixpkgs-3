From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove gobject-introspection and put pkgconfig in native
Date: Sat, 28 Sep 2019 16:05:50 +0000
Message-ID: <69866.patch.fb6dd16789f7@nixpkgs.nixlore.dev>
In-Reply-To: <69866@nixpkgs.nixlore.dev>
References: <69866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69866/commits/fb6dd16789f7e8069407ee03ca70559218368dc9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/mailreaders/hasmail/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/hasmail/default.nix b/pkgs/applications/networking/mailreaders/hasmail/default.nix
index 2e2042d8b073..49f0ac533659 100644
--- a/pkgs/applications/networking/mailreaders/hasmail/default.nix
+++ b/pkgs/applications/networking/mailreaders/hasmail/default.nix
@@ -21,9 +21,11 @@ buildGoModule rec {
 
   modSha256 = "0z3asz7v1izg81f9xifx9s2sp5hly173hajsn9idi3bkv0h78is2";
 
-  buildInputs = [
+  nativeBuildInputs = [
     pkgconfig
-    gobject-introspection
+  ];
+
+  buildInputs = [
     pango
     cairo
     gtk2
