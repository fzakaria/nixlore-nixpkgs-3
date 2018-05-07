From: "Roland Koebler" <rk@simple-is-better.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-utax: init at 20140115
Date: Mon, 07 May 2018 23:22:09 +0000
Message-ID: <40152.patch.98501d065883@nixpkgs.nixlore.dev>
In-Reply-To: <40152@nixpkgs.nixlore.dev>
References: <40152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40152/commits/98501d065883836e2f04aac8ac4c4369971058c2
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/utax/default.nix | 81 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/utax/default.nix

diff --git a/pkgs/misc/cups/drivers/utax/default.nix b/pkgs/misc/cups/drivers/utax/default.nix
new file mode 100644
index 000000000000..587a37d48513
--- /dev/null
+++ b/pkgs/misc/cups/drivers/utax/default.nix
@@ -0,0 +1,81 @@
+{ stdenv, fetchurl, patchelf, mmv, cups }:
+
+stdenv.mkDerivation rec {
+  name = "utax-ppd-${version}";
+  version = "20140115";
+
+  src = fetchurl {
+    url = http://www.utax.de/C125712200447418/vwLookupDownloads/TALinuxPackages_cCD-cLP_20140115.tar.gz/$FILE/TALinuxPackages_cCD-cLP_20140115.tar.gz;
+    sha256 = "d5031282b32266912f08c9f9b19b092c93e8aabda925d83a505e48e185e172ad";
+  };
+
+  nativeBuildInputs = [ patchelf mmv ];
+  buildInputs = [ cups ];
+  inherit cups;
+
+  outputs = [ "out" "French" "German" "Italian" "Portuguese" "Spanish" ]; 
+
+  preferLocalBuild = true;
+  archdir = if stdenv.hostPlatform.system == "x86_64-linux" then "64bit"
+       else if stdenv.hostPlatform.system == "i686-linux"   then "32bit"
+       else throw "Error: Platform '${stdenv.hostPlatform.system}' not supported, currently Linux i686/x86_64 only";
+
+  buildPhase = ''
+    # patch kyofilter_B
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "LP 3335_LP 4335 series/$archdir/EU/English/kyofilter_B"
+    patchelf --set-rpath ${cups.lib}/lib "LP 3335_LP 4335 series/$archdir/EU/English/kyofilter_B"
+
+    # fix ppd-filenames
+    mmv "*/*/*/*/*.PPD" "#1/#2/#3/#4/#5.ppd"
+  '';
+
+  installPhase = ''
+    # install kyofilter_B
+    mkdir -p "$out/bin"
+    cp "LP 3335_LP 4335 series/$archdir/EU/English/kyofilter_B" "$out/bin/"
+    chmod 555 "$out/bin/kyofilter_B"
+
+    # copy all ppds
+    mkdir -p "$out/share/cups/model/UTAX_TA/"
+    mkdir -p "$out/share/cups/model/UTAX_TA/English"
+    mkdir -p "$French/share/cups/model/UTAX_TA/French"
+    mkdir -p "$German/share/cups/model/UTAX_TA/German"
+    mkdir -p "$Italian/share/cups/model/UTAX_TA/Italian"
+    mkdir -p "$Portuguese/share/cups/model/UTAX_TA/Portuguese"
+    mkdir -p "$Spanish/share/cups/model/UTAX_TA/Spanish"
+    mcp "*/$archdir/EU/English/*.ppd"           "$out/share/cups/model/UTAX_TA/English/#2.ppd"
+    mcp "*/$archdir/EU/French/*.ppd"         "$French/share/cups/model/UTAX_TA/French/#2.ppd"
+    mcp "*/$archdir/EU/German/*.ppd"         "$German/share/cups/model/UTAX_TA/German/#2.ppd"
+    mcp "*/$archdir/EU/Italian/*.ppd"       "$Italian/share/cups/model/UTAX_TA/Italian/#2.ppd"
+    mcp "*/$archdir/EU/Portuguese/*.ppd" "$Portuguese/share/cups/model/UTAX_TA/Portuguese/#2.ppd"
+    mcp "*/$archdir/EU/Spanish/*.ppd"       "$Spanish/share/cups/model/UTAX_TA/Spanish/#2.ppd"
+  '';
+
+  preFixup = ''
+    # fix path to kyofilter_B
+    for dir in $out $French $German $Italian $Portuguese $Spanish; do
+        for f in $dir/share/cups/model/UTAX_TA/*/*.ppd; do
+            substituteInPlace "$f" --replace "/usr/lib/cups/filter/kyofilter_B" "$out/bin/kyofilter_B"
+        done
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "CUPS drivers for UTAX printers";
+    long_description = ''
+      Printer driver for UTAX printers, for CUPS, english version,
+      directly from the manufacturer.
+      UTAX printers are mostly re-branded Kyocera printers.
+      Only for Linux i686 and x86_64.
+
+      Supported printer-series: CD*, CDC*, CLP*, DC*, LP*, TA*.
+
+      Available languages: English, French, German, Italian, Portuguese, Spanish.
+      By default, only the English PPD-versions are installed.
+      '';
+    homepage = "http://www.utax.de/";
+    license = licenses.mit;
+    maintainers = [ maintainers.rkoe ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fb532e14c47..7b34e6641e61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20552,6 +20552,8 @@ with pkgs;
 
   cups-dymo = callPackage ../misc/cups/drivers/dymo {};
 
+  cups-utax = callPackage ../misc/cups/drivers/utax { };
+
   cups-toshiba-estudio = callPackage ../misc/cups/drivers/estudio {};
 
   cups-zj-58 =  callPackage ../misc/cups/drivers/zj-58 { };
