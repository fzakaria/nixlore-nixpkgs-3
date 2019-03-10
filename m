From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] e2fsprogs: enable tests (previously explicitly disabled)
Date: Sun, 10 Mar 2019 09:00:00 +0000
Message-ID: <57229.patch.8add9b7c2126@nixpkgs.nixlore.dev>
In-Reply-To: <57229@nixpkgs.nixlore.dev>
References: <57229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57229/commits/8add9b7c2126c7be6736daf86bcc436821851112
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/e2fsprogs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
index 10b7344bc7ab..15346dcc30e1 100644
--- a/pkgs/tools/filesystems/e2fsprogs/default.nix
+++ b/pkgs/tools/filesystems/e2fsprogs/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     ];
 
   checkInputs = [ perl ];
-  doCheck = false; # fails
+  doCheck = true;
 
   postInstall = ''
     # avoid cycle between outputs
