From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] requires xcode
Date: Tue, 12 Dec 2017 03:27:18 +0000
Message-ID: <32583.patch.7065bfd9898d@nixpkgs.nixlore.dev>
In-Reply-To: <32583@nixpkgs.nixlore.dev>
References: <32583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32583/commits/7065bfd9898d462e58edbde88729b3cdef24e3be
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/cocoapods/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/mobile/cocoapods/default.nix b/pkgs/development/mobile/cocoapods/default.nix
index fd38a085b152..56624370b14a 100644
--- a/pkgs/development/mobile/cocoapods/default.nix
+++ b/pkgs/development/mobile/cocoapods/default.nix
@@ -9,6 +9,7 @@ bundlerEnv rec {
     description     = "CocoaPods manages dependencies for your Xcode projects.";
     homepage        = https://github.com/CocoaPods/CocoaPods;
     license         = licenses.mit;
+    platforms       = platforms.darwin;
     maintainers     = with maintainers; [
       peterromfeldhk
     ];
