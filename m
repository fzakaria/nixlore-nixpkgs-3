From: "Will Dietz" <github@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libphonenumber: pname-ify
Date: Wed, 04 Sep 2019 00:48:50 +0000
Message-ID: <68067.patch.3bae6c2b52c7@nixpkgs.nixlore.dev>
In-Reply-To: <68067@nixpkgs.nixlore.dev>
References: <68067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68067/commits/3bae6c2b52c72e60470c736eae92b774bbd0b9f6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jonringer!

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/libraries/libphonenumber/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libphonenumber/default.nix b/pkgs/development/libraries/libphonenumber/default.nix
index 827153761774..17f0a61bf860 100644
--- a/pkgs/development/libraries/libphonenumber/default.nix
+++ b/pkgs/development/libraries/libphonenumber/default.nix
@@ -4,7 +4,7 @@ let
   version = "8.10.17";
 in
 stdenv.mkDerivation {
-  name = "phonenumber-${version}";
+  pname = "phonenumber";
   inherit version;
 
   src = fetchFromGitHub {
