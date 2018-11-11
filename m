From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use version rather than sha for revision.
Date: Sun, 11 Nov 2018 10:11:22 +0000
Message-ID: <50228.patch.1baf9db4e8b5@nixpkgs.nixlore.dev>
In-Reply-To: <50228@nixpkgs.nixlore.dev>
References: <50228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50228/commits/1baf9db4e8b5dca6c3403077fb0dbc5b27754d09
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/uftrace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/uftrace/default.nix b/pkgs/development/tools/uftrace/default.nix
index d8ff7472bce9..7d5569b4376b 100644
--- a/pkgs/development/tools/uftrace/default.nix
+++ b/pkgs/development/tools/uftrace/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "namhyung";
     repo = "uftrace";
-    rev = "5766876f56b1bfcad76370d20f9f8b002a01e57d";
+    rev = "v${version}";
     sha256 = "1jb4dp6crvfzxzmi5iflc7p13b7p2v1djyj6smbf9ns4wr515y6b";
   };
 
