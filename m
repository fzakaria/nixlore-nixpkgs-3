From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepin.deepin-screenshot: search FHS hard coded paths (for debuging)
Date: Sat, 13 Apr 2019 23:16:40 +0000
Message-ID: <59429.patch.e4745e83633c@nixpkgs.nixlore.dev>
In-Reply-To: <59429@nixpkgs.nixlore.dev>
References: <59429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59429/commits/e4745e83633c1d0609f46bbda6073e73892f19e2
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/deepin-screenshot/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/deepin/deepin-screenshot/default.nix b/pkgs/desktops/deepin/deepin-screenshot/default.nix
index 54ec4cb62d42..6585bc78c588 100644
--- a/pkgs/desktops/deepin/deepin-screenshot/default.nix
+++ b/pkgs/desktops/deepin/deepin-screenshot/default.nix
@@ -38,12 +38,17 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
+    searchHardCodedPaths
     patchShebangs generate_translations.sh
     fixPath ${deepin-turbo} /usr/bin/deepin-turbo-invoker src/dbusservice/com.deepin.Screenshot.service
     fixPath $out /usr/bin/deepin-screenshot src/dbusservice/com.deepin.Screenshot.service
     substituteInPlace src/mainwindow.cpp --replace '"xdg-open,%1"' '"${xdg_utils}/bin/xdg-open,%1"'
   '';
 
+  postFixup = ''
+    searchHardCodedPaths $out
+  '';
+
   passthru.updateScript = deepin.updateScript { inherit name; };
 
   meta = with stdenv.lib; {
