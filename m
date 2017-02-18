From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Jailbreak extras to allow xmonad 0.13
Date: Sat, 18 Feb 2017 02:05:59 +0000
Message-ID: <22927.patch.8ca8d9cd599f@nixpkgs.nixlore.dev>
In-Reply-To: <22927@nixpkgs.nixlore.dev>
References: <22927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22927/commits/8ca8d9cd599fe27374fa0d43f706a00428713bba
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ff6dbfa1b092..0a0c7ee0644b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -862,4 +862,7 @@ self: super: {
 
   # https://github.com/Gabriel439/Haskell-DirStream-Library/issues/8
   dirstream = doJailbreak super.dirstream;
+
+  # https://github.com/xmonad/xmonad-extras/issues/3
+  xmonad-extras = doJailbreak super.xmonad-extras;
 }
