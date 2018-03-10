From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keepassxc: attempt to fix macOS
Date: Sat, 10 Mar 2018 11:27:09 +0000
Message-ID: <36745.patch.813854aa986c@nixpkgs.nixlore.dev>
In-Reply-To: <36745@nixpkgs.nixlore.dev>
References: <36745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36745/commits/813854aa986c65981e4a9e6d43ceebed62a31e03
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/community.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index ddb5f96ccfdc..df5be23a997d 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -14,6 +14,7 @@
 , yubikey-personalization
 , libXi
 , qtx11extras
+, qtmacextras
 
 , withKeePassBrowser ? true
 , withKeePassSSHAgent ? true
@@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
     qtx11extras
     yubikey-personalization
     zlib
-  ];
+  ] ++ optionals (stdenv.isDarwin) [ qtmacextras ];
 
   postInstall = optionalString stdenv.isDarwin ''
     # Make it work without Qt in PATH.
