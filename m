From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] uim: prefer libnotify instead of knotify because it works with both GTK and QT
Date: Tue, 05 Dec 2017 12:17:30 +0000
Message-ID: <32339.patch.83713d4277c4@nixpkgs.nixlore.dev>
In-Reply-To: <32339@nixpkgs.nixlore.dev>
References: <32339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32339/commits/83713d4277c41140178f7a56ea06249fc8ef80f0
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/uim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index 22f6a761c6a1..58c3a8a58e60 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -8,7 +8,7 @@
 , withQt4 ? withQt, qt4 ? null
 , withKde ? withQt
 , withKde4 ? withKde && withQt4, kdelibs4 ? null, automoc4 ? null
-, withKNotify4 ? withKde4
+, withKNotify4 ? false
 , withLibnotify ? !withKNotify4, libnotify ? null
 , withSqlite ? true, sqlite ? null
 , withNetworking ? true, curl ? null, openssl ? null
