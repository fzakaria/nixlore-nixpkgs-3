From: "Tom Sydney Kerckhove" <syd@cs-syd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed the name and quotes for bash
Date: Thu, 09 Apr 2020 10:44:23 +0000
Message-ID: <84798.patch.dceb5bf7104f@nixpkgs.nixlore.dev>
In-Reply-To: <84798@nixpkgs.nixlore.dev>
References: <84798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84798/commits/dceb5bf7104ff5dc0b9d68b94d638421e9391eee
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cups/drivers/brother/mfc6490cw/default.nix   | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/cups/drivers/brother/mfc6490cw/default.nix b/pkgs/misc/cups/drivers/brother/mfc6490cw/default.nix
index 041ff6d1a5b0..d8fd09de1d47 100644
--- a/pkgs/misc/cups/drivers/brother/mfc6490cw/default.nix
+++ b/pkgs/misc/cups/drivers/brother/mfc6490cw/default.nix
@@ -28,7 +28,7 @@ in rec {
       url = "https://download.brother.com/welcome/dlf006180/${model}lpr-${version}.i386.deb";
       sha256 = "1p33aal3dv3r03v9nbafrzx2bhij34hrsg2d71kwm738a8n18vnj";
     };
-    name = "${model}drv-${version}";
+    name = "${model}lpr-${version}";
 
     nativeBuildInputs = [ dpkg makeWrapper ];
 
@@ -80,12 +80,12 @@ in rec {
     # of the ppd file.
     installPhase = ''
       basedir=${driver}/${reldir}
-      dir=$out/${reldir}
-      file=$dir/cupswrapper/cupswrapper${model}
+      dir="$out/${reldir}"
+      file="$dir/cupswrapper/cupswrapper${model}"
       echo "Substituting $file"
-      mkdir -p $out/share/cups/model
-      mkdir -p $out/lib/cups/filter
-      substituteInPlace $file \
+      mkdir -p "$out/share/cups/model"
+      mkdir -p "$out/lib/cups/filter"
+      substituteInPlace "$file" \
         --replace '/usr/local/Brother/''${device_model}/''${printer_model}/lpd/filter''${printer_model}' "$basedir/${filterFile}" \
         --replace /usr/share/cups/model "$out/share/cups/model" \
         --replace /usr/share/ppd "$out/share/ppd" \
@@ -95,12 +95,12 @@ in rec {
         --replace /usr/lib64/cups/backend "$out/lib64/cups/backend" \
         --replace '/usr/local/Brother/''${device_model}/''${printer_model}' "$dir" \
         --replace '/usr/bin/psnup' '${psutils}/bin/psnup'
-      wrapProgram $file \
+      wrapProgram "$file" \
         --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils gnugrep gnused ghostscript]}
       echo "We expect something like \"lpinfo: not found\", this can be ignored."
       $file
       lpdwrapperfile="$out/lib/cups/filter/brlpdwrapper${model}"
-      wrapProgram $lpdwrapperfile \
+      wrapProgram "$lpdwrapperfile" \
         --prefix PATH : ${stdenv.lib.makeBinPath [ coreutils gnugrep gnused psutils ghostscript ]}
     '';
 
