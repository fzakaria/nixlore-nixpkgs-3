From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] winswitch: mark broken per discussion on PR
Date: Mon, 10 Jun 2019 03:04:21 +0000
Message-ID: <62920.patch.8d0f93820001@nixpkgs.nixlore.dev>
In-Reply-To: <62920@nixpkgs.nixlore.dev>
References: <62920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62920/commits/8d0f938200016b01fdc8b20b5db25c72ee61b5c5
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/winswitch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/X11/winswitch/default.nix b/pkgs/tools/X11/winswitch/default.nix
index cd9d6aecdefb..832ff2f33c4e 100644
--- a/pkgs/tools/X11/winswitch/default.nix
+++ b/pkgs/tools/X11/winswitch/default.nix
@@ -38,6 +38,7 @@ let
     doCheck = false;
 
     meta.platforms = stdenv.lib.platforms.linux;
+    meta.broken = true; # Needs older XPRA? See https://github.com/NixOS/nixpkgs/pull/58151#issuecomment-491594198
   };
 in stdenv.lib.overrideDerivation base (b: {
   postFixup = b.postFixup + ''
