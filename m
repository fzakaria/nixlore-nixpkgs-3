From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] SmartOS: Fix w3m build
Date: Wed, 27 Aug 2014 14:48:37 +0000
Message-ID: <3816.patch.de53db9e8a33@nixpkgs.nixlore.dev>
In-Reply-To: <3816@nixpkgs.nixlore.dev>
References: <3816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3816/commits/de53db9e8a334c8ccdcd3a0062ba36f1c3b2f7e0
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/w3m/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
index 5f046f7b7328..e1ad9c502b58 100644
--- a/pkgs/applications/networking/browsers/w3m/default.nix
+++ b/pkgs/applications/networking/browsers/w3m/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     sha256 = "1qx9f0kprf92r1wxl3sacykla0g04qsi0idypzz24b7xy9ix5579";
   };
 
+  NIX_LDFLAGS = "-lsocket -lnsl";
+
   patches = [ ./glibc214.patch ]
     # Patch for the newer unstable boehm-gc 7.2alpha. Not all platforms use that
     # alpha. At the time of writing this, boehm-gc-7.1 is the last stable.
