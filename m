From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] Revert "qtstyleplugin-kvantum: mark as broken"
Date: Tue, 10 Apr 2018 20:20:22 +0000
Message-ID: <38702.patch.d20c6ffd657a@nixpkgs.nixlore.dev>
In-Reply-To: <38702@nixpkgs.nixlore.dev>
References: <38702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38702/commits/d20c6ffd657a61ec607467ef1c8c9ced94d0b5ab
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer broken on master, fixed by
version bump in 35049f9e61dd4e87413d137122cced4764f50f2f.

This reverts commit 2456b4e4a51073b5cff640f54328240ca315f7fa.
---
 pkgs/development/libraries/qtstyleplugin-kvantum/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
index e81368b216f0..5085d9bf5ef9 100644
--- a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
+++ b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
@@ -27,6 +27,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     platforms = platforms.linux;
     maintainers = [ maintainers.bugworm ];
-    broken = true; # 2018-04-10
   };
 }
