From: "Shaun Sharples" <shaun.sharples@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Named a fontconfig patch that has a questionmark in url
Date: Wed, 26 Nov 2014 15:10:24 +0000
Message-ID: <5135.patch.facb5ed0b4fe@nixpkgs.nixlore.dev>
In-Reply-To: <5135@nixpkgs.nixlore.dev>
References: <5135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5135/commits/facb5ed0b4feecec66655a4d27315819dc100cb9
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 72906232eff9..e9b0413a3836 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (fetchpatch {
+      name = "fc-cache-bug-77252.patch";
       url = "http://cgit.freedesktop.org/fontconfig/patch/?id=f44157c809d280e2a0ce87fb078fc4b278d24a67";
       sha256 = "19s5irclg4irj2yxd7xw9yikbazs9263px8qbv4r21asw06nfalv";
     })
