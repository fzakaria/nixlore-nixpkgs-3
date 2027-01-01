From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transmission_4-qt: skip QT.filterbar on darwin
Date: Fri, 01 Jan 2027 19:11:36 +0000
Message-ID: <610254.patch.0cda3152b750@nixpkgs.nixlore.dev>
In-Reply-To: <610254@nixpkgs.nixlore.dev>
References: <610254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610254/commits/0cda3152b7504c66af6a8abea721670ec975e5f2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101191136.5kwQfoVatXFfixsnoGeUk1IyX5Vne0wvMN7Zs-D3y18@z>

---
 pkgs/by-name/tr/transmission_4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index eab17361093a..31f4c531be0a 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (
 
     # These tests fail in darwin sandbox.
     checkFlags = optionals (stdenv.hostPlatform.isDarwin && enableQt) [
-      "ARGS=-E '^QT[.](add-data|main-window|dbus-interop)$$'"
+      "ARGS=-E '^QT[.](add-data|filterbar|main-window|dbus-interop)$$'"
     ];
 
     patches = [
