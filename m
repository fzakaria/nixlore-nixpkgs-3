From: "Oleg Pykhalov" <go.wigust@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible: install man pages
Date: Mon, 13 Aug 2018 13:05:19 +0000
Message-ID: <44980.patch.e656e2fbe1f0@nixpkgs.nixlore.dev>
In-Reply-To: <44980@nixpkgs.nixlore.dev>
References: <44980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44980/commits/e656e2fbe1f03e83191055795b0c96300a129dc1
X-GitHub-Login: wigust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index afc9b44d42f2..1d0d499db03c 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -7,6 +7,8 @@ let
     pname = "ansible";
     inherit version;
 
+    outputs = [ "out" "man" ];
+
     src = fetchurl {
       url = "https://releases.ansible.com/ansible/${pname}-${version}.tar.gz";
       inherit sha256;
@@ -16,6 +18,12 @@ let
       sed -i "s,/usr/,$out," lib/ansible/constants.py
     '';
 
+    postInstall = ''
+      for m in docs/man/man1/*; do
+        install -vD $m -t $man/share/man/man1
+      done
+    '';
+
     doCheck = false;
     dontStrip = true;
     dontPatchELF = true;
