From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookworm: fixing the executable name
Date: Mon, 13 Apr 2020 13:35:16 +0000
Message-ID: <85150.patch.edd5c2433bf8@nixpkgs.nixlore.dev>
In-Reply-To: <85150@nixpkgs.nixlore.dev>
References: <85150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85150/commits/edd5c2433bf89cc946e49332b2ad42e0298be7ca
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the executable name used to be 'com.github.babluboy.bookworm',
this commit changes it to just 'bookworm'.
---
 pkgs/applications/office/bookworm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/office/bookworm/default.nix b/pkgs/applications/office/bookworm/default.nix
index f7ec9bf5c602..64d0de71bd0f 100644
--- a/pkgs/applications/office/bookworm/default.nix
+++ b/pkgs/applications/office/bookworm/default.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation rec {
   postPatch = ''
     chmod +x meson/post_install.py
     patchShebangs meson/post_install.py
+
+    # this changes the executable name
+    # from 'com.github.babluboy.bookworm' to 'bookworm'
+    sed -i "s/    meson.project_name(),/    'bookworm',/g" meson.build;
   '';
 
   # These programs are expected in PATH from the source code and scripts
