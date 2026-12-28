From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] twolame: enable strictDeps
Date: Mon, 28 Dec 2026 23:05:40 +0000
Message-ID: <608708.patch.bcf959522f7b@nixpkgs.nixlore.dev>
In-Reply-To: <608708@nixpkgs.nixlore.dev>
References: <608708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608708/commits/bcf959522f7bbace2aa822f76fb327647aad1758
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twolame/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tw/twolame/package.nix b/pkgs/by-name/tw/twolame/package.nix
index e36a2b3741ff..65ee9c7753c5 100644
--- a/pkgs/by-name/tw/twolame/package.nix
+++ b/pkgs/by-name/tw/twolame/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation {
   ];
   buildInputs = [ libsndfile ];
 
+  strictDeps = true;
+
   configureFlags = [ "CFLAGS=-std=gnu17" ];
 
   doCheck = false; # fails with "../build-scripts/test-driver: line 107: -Mstrict: command not found"
