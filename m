From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwallet-pam: wrap pam_kwallet_init
Date: Mon, 30 Sep 2019 21:45:38 +0000
Message-ID: <70140.patch.a296cc254f68@nixpkgs.nixlore.dev>
In-Reply-To: <70140@nixpkgs.nixlore.dev>
References: <70140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70140/commits/a296cc254f6845dccb05402eb8f7ce5c9ca172ac
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a compatible env as kwalletd daemon. Need to wrap it to
correct this.

Fixes #68316
---
 pkgs/desktops/plasma-5/kwallet-pam.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/plasma-5/kwallet-pam.nix b/pkgs/desktops/plasma-5/kwallet-pam.nix
index b4fd032cf1f7..7ddd6e2abb77 100644
--- a/pkgs/desktops/plasma-5/kwallet-pam.nix
+++ b/pkgs/desktops/plasma-5/kwallet-pam.nix
@@ -7,4 +7,8 @@ mkDerivation {
   postPatch = ''
     sed -i pam_kwallet_init -e "s|socat|${lib.getBin socat}/bin/socat|"
   '';
+  postFixup = ''
+    wrapQtApp $out/libexec/pam_kwallet_init
+  '';
+  dontWrapQtApps = true;
 }
