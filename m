From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screengrab: init at 2016-02-24
Date: Fri, 14 Oct 2016 23:41:04 +0000
Message-ID: <19561.c253944880@nixpkgs.nixlore.dev>
In-Reply-To: <19561@nixpkgs.nixlore.dev>
References: <19561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19561#issuecomment-253944880
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need the following to get it working:

``` patch
diff --git a/pkgs/desktops/lxqt/optional/screengrab/default.nix b/pkgs/desktops/lxqt/optional/screengrab/default.nix
index 370c741..2cf322b 100644
--- a/pkgs/desktops/lxqt/optional/screengrab/default.nix
+++ b/pkgs/desktops/lxqt/optional/screengrab/default.nix
@@ -35,6 +35,13 @@ stdenv.mkDerivation rec {

   cmakeFlags = [ "-DSG_USE_SYSTEM_QXT=ON" ];

+  postFixup = ''
+    target=$out/bin/screengrab
+    patchelf \
+      --set-rpath "$(patchelf --print-rpath "$target"):$out/lib/screengrab" \
+      "$target"
+  '';
+
   meta = with stdenv.lib; {
     description = "Crossplatform tool for fast making screenshots";
     homepage = https://github.com/lxde/screengrab;
```
