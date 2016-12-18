From: "Tadas Barzdzius" <tadas@barzdzius.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-gyp: fix darwin build without xcode or CLT
Date: Sun, 18 Dec 2016 22:39:36 +0000
Message-ID: <21274.patch.0b2127e6d1c8@nixpkgs.nixlore.dev>
In-Reply-To: <21274@nixpkgs.nixlore.dev>
References: <21274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21274/commits/0b2127e6d1c87f540897550504e6e7d2cbd098ba
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60fff564addb..9e3df6c49665 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12387,6 +12387,10 @@ in {
       sha256 = "1imgxsl4mr1662vsj2mlnpvvrbz71yk00w8p85vi5bkgmc6awgiz";
     };
 
+    prePatch = optionals pkgs.stdenv.isDarwin ''
+      sed -i 's/raise.*No Xcode or CLT version detected.*/version = "7.0.0"/' pylib/gyp/xcode_emulation.py
+    '';
+
     patches = optionals pkgs.stdenv.isDarwin [
       ../development/python-modules/gyp/no-darwin-cflags.patch
     ];
