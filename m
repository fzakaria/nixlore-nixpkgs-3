From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libressl_3_1: init at 3.1.1
Date: Tue, 19 May 2020 19:57:41 +0000
Message-ID: <88195.patch.5a287e710223@nixpkgs.nixlore.dev>
In-Reply-To: <88195@nixpkgs.nixlore.dev>
References: <88195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88195/commits/5a287e71022341abdd91f327d091348ab25ad390
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix                 | 3 ++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 285d7b607e7b..6a93ecb8e890 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -79,4 +79,9 @@ in {
     version = "3.0.2";
     sha256 = "13ir2lpxz8y1m151k7lrx306498nzfhwlvgkgv97v5cvywmifyyz";
   };
+
+  libressl_3_1 = generic {
+    version = "3.1.1";
+    sha256 = "006vnr14499fdsvyy0ddpvcn13habymfxxvmqk2aybispdgcximx";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b92c8e91b5b6..404beb50228b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14000,7 +14000,8 @@ in
 
   inherit (callPackages ../development/libraries/libressl { })
     libressl_2_9
-    libressl_3_0;
+    libressl_3_0
+    libressl_3_1;
 
   libressl = libressl_3_0;
 
