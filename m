From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg_utils: fixes #14060
Date: Sun, 20 Mar 2016 00:51:48 +0000
Message-ID: <14068.patch.621ed3599103@nixpkgs.nixlore.dev>
In-Reply-To: <14068@nixpkgs.nixlore.dev>
References: <14068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14068/commits/621ed3599103aa5050e71259cb55dd37d60ac31a
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdg-utils/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index 7df698dc3ae9..e7233d0f7145 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -39,6 +39,12 @@ stdenv.mkDerivation rec {
       sed "s# $(basename "$tool") # $tool #g" -i "$out"/bin/*
     done
 
+    substituteInPlace $out/bin/xdg-open \
+      --replace "/usr/bin/printf" "${coreutils}/bin/printf"
+
+    substituteInPlace $out/bin/xdg-mime \
+      --replace "/usr/bin/file" "${file}/bin/file"
+
     sed 's# which # type -P #g' -i "$out"/bin/*
   '';
 
