From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add Postman meta info
Date: Mon, 08 Jan 2018 13:37:46 +0000
Message-ID: <33608.patch.445721477ff4@nixpkgs.nixlore.dev>
In-Reply-To: <33608@nixpkgs.nixlore.dev>
References: <33608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33608/commits/445721477ff4244e0ab6d91b46461b5969c883b1
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                     |  6 ++++++
 pkgs/development/postman/default.nix | 12 ++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 1f2c448470b3..fb9fb81398bb 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -471,6 +471,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "PostgreSQL License";
   };
 
+  postman = {
+    fullName = "Postman EULA";
+    url = https://www.getpostman.com/licenses/postman_base_app;
+    free = false;
+  };
+
   psfl = spdx {
     spdxId = "Python-2.0";
     fullName = "Python Software Foundation License version 2";
diff --git a/pkgs/development/postman/default.nix b/pkgs/development/postman/default.nix
index 8c37059f0ada..c76808ed334f 100644
--- a/pkgs/development/postman/default.nix
+++ b/pkgs/development/postman/default.nix
@@ -58,4 +58,16 @@ stdenv.mkDerivation {
     EOF
     chmod +x $out/bin/postman
   '';
+
+  meta = with stdenv.lib; {
+    description = "GUI for API development";
+    homepage = https://www.getpostman.com;
+    license = licenses.postman;
+    maintainers = [ manveru ];
+    platforms = ["x86_64-linux"];
+    longDescription = ''
+      A powerful GUI platform to make your API development faster & easier, from
+      building API requests through testing, documentation and sharing.
+    '';
+  };
 }
