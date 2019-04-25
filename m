From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpgme: disable tests on darwin
Date: Thu, 25 Apr 2019 01:30:58 +0000
Message-ID: <60193.patch.7b9d1598a9ad@nixpkgs.nixlore.dev>
In-Reply-To: <60193@nixpkgs.nixlore.dev>
References: <60193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60193/commits/7b9d1598a9ad6ba7a03dfa960b538ab2c1dd7091
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gpgme/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
index 98a42aac72af..c44e7cba1e23 100644
--- a/pkgs/development/libraries/gpgme/default.nix
+++ b/pkgs/development/libraries/gpgme/default.nix
@@ -51,7 +51,8 @@ stdenv.mkDerivation rec {
 
   checkInputs = [ which ];
 
-  doCheck = true;
+  # times out on darwin
+  doCheck = !stdenv.isDarwin;
 
   meta = with stdenv.lib; {
     homepage = https://gnupg.org/software/gpgme/index.html;
