From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfssl: 1.3.2 -> 1.3.3
Date: Sun, 15 Sep 2019 10:52:12 +0000
Message-ID: <68833.patch.8e24684129da@nixpkgs.nixlore.dev>
In-Reply-To: <68833@nixpkgs.nixlore.dev>
References: <68833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68833/commits/8e24684129dad4897bf6d75a04bd7d7e8fb8aa5c
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cfssl/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
index 8d8497f6cb94..4ab9b808572f 100644
--- a/pkgs/tools/security/cfssl/default.nix
+++ b/pkgs/tools/security/cfssl/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   pname = "cfssl";
-  version = "1.3.2";
+  version = "1.3.3";
 
   goPackagePath = "github.com/cloudflare/cfssl";
 
@@ -10,20 +10,9 @@ buildGoPackage rec {
     owner = "cloudflare";
     repo = "cfssl";
     rev = version;
-    sha256 = "0j2gz2vl2pf7ir7sc7jrwmjnr67hk4qhxw09cjx132jbk337jc9x";
+    sha256 = "1y61li4ray4gkzv8my3qy80038v2q7vk35m3vwbbkp8hyy8fk362";
   };
 
-  # The following patch ensures that the auth-key decoder doesn't break,
-  # if the auth-key file contains leading or trailing whitespaces.
-  # https://github.com/cloudflare/cfssl/pull/923 is merged
-  # remove patch when it becomes part of a release.
-  patches = [
-    (fetchpatch {
-      url    = "https://github.com/cloudflare/cfssl/commit/7e13f60773c96644db9dd8d342d42fe3a4d26f36.patch";
-      sha256 = "1z2v2i8yj7qpj8zj5f2q739nhrr9s59jwzfzk52wfgssl4vv5mn5";
-    })
-  ];
-
   meta = with stdenv.lib; {
     homepage = https://cfssl.org/;
     description = "Cloudflare's PKI and TLS toolkit";
