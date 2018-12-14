From: "Jim Fowler" <fowler@math.osu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] hashcash: init at 1.22
Date: Fri, 14 Dec 2018 16:13:51 +0000
Message-ID: <52075.patch.e66d3074976c@nixpkgs.nixlore.dev>
In-Reply-To: <52075@nixpkgs.nixlore.dev>
References: <52075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52075/commits/e66d3074976c9fe4a377030b547e3c9bf0d0f943
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/hashcash/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/hashcash/default.nix b/pkgs/tools/security/hashcash/default.nix
index 5c63845a584a..521dcf87a5f3 100644
--- a/pkgs/tools/security/hashcash/default.nix
+++ b/pkgs/tools/security/hashcash/default.nix
@@ -22,8 +22,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "Hashcash is a proof-of-work algorithm, which has been used as a denial-of-service counter measure technique in a number of systems.";
+    description = "Proof-of-work algorithm used as spam and denial-of-service counter measure";
     homepage = http://hashcash.org;
     license = licenses.gpl2;
+    maintainers = with maintainers; [ kisonecat ];
   };
 }
