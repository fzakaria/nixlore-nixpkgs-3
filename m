From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] patchutils: fix tests
Date: Sat, 05 Jan 2019 13:29:20 +0000
Message-ID: <53449.patch.0b1831bf0cb0@nixpkgs.nixlore.dev>
In-Reply-To: <53449@nixpkgs.nixlore.dev>
References: <53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53449/commits/0b1831bf0cb0b84a83ab809f545ab597ae600e48
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/patchutils/default.nix b/pkgs/tools/text/patchutils/default.nix
index 9264fde0be41..e97b602817af 100644
--- a/pkgs/tools/text/patchutils/default.nix
+++ b/pkgs/tools/text/patchutils/default.nix
@@ -29,7 +29,15 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  doCheck = false; # fails
+  doCheck = true;
+  preCheck = ''
+    find tests -type f -name 'run-test' \
+      -exec echo "Patching {}" \; \
+      -exec sed -i '{}' -e 's|/bin/echo|echo|g' \;
+
+    patchShebangs tests
+    chmod a+x scripts/*
+  '';
 
   meta = with stdenv.lib; {
     description = "Tools to manipulate patch files";
