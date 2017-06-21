From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] kwallet: remove legacy D-Bus service
Date: Wed, 21 Jun 2017 13:58:48 +0000
Message-ID: <26748.patch.1b6543c21523@nixpkgs.nixlore.dev>
In-Reply-To: <26748@nixpkgs.nixlore.dev>
References: <26748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26748/commits/1b6543c2152345a57935a0bd42524940ba294c4b
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kwallet.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/kwallet.nix b/pkgs/development/libraries/kde-frameworks/kwallet.nix
index 82285f595787..9373be89c905 100644
--- a/pkgs/development/libraries/kde-frameworks/kwallet.nix
+++ b/pkgs/development/libraries/kde-frameworks/kwallet.nix
@@ -19,4 +19,7 @@ mkDerivation {
     sed -i src/runtime/kwalletd/org.kde.kwalletd5.service.in \
         -e 's|@CMAKE_INSTALL_PREFIX@/bin|@KDE_INSTALL_BINDIR@|'
   '';
+  postFixup = ''
+    rm "''${!outputBin}/share/dbus-1/services/org.kde.kwalletd.service"
+  '';
 }
