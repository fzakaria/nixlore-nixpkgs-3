From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add triumph-adler printing driver
Date: Fri, 19 Jun 2015 10:12:02 +0000
Message-ID: <8403.patch.04bc58d896e2@nixpkgs.nixlore.dev>
In-Reply-To: <8403@nixpkgs.nixlore.dev>
References: <8403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8403/commits/04bc58d896e26785c187b3a7bb5c03fe648a520f
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cups/drivers/triumph-adler/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/misc/cups/drivers/triumph-adler/default.nix

diff --git a/pkgs/misc/cups/drivers/triumph-adler/default.nix b/pkgs/misc/cups/drivers/triumph-adler/default.nix
new file mode 100644
index 000000000000..479a0f52d0a1
--- /dev/null
+++ b/pkgs/misc/cups/drivers/triumph-adler/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl, patchelf, cups, gcc }:
+
+let
+  arch = if stdenv.system == "x86_64-linux" then "64bit" else "32bit";
+  region = "Global";
+  lang = "English";
+in
+
+stdenv.mkDerivation rec {
+  name = "triumph-adler-${version}";
+  version = "20140115";
+
+  src = fetchurl {
+    url = "http://www.triumph-adler.de/C125712200447418/vwLookupDownloads/TALinuxPackages_cCD-cLP_${version}.tar.gz/$FILE/TALinuxPackages_cCD-cLP_${version}.tar.gz";
+    sha256 = "1bbjw62y2j2ya0xdh9d9pnmfi4rc16dv3yf910pr2ri2nf1140ym";
+  };
+
+  buildInputs = [ cups patchelf gcc ];
+
+  installPhase = ''
+    # Install all PPD files
+    mkdir -p "$out/share/cups/model/UTAX_TA/"
+    find */${arch}/${region}/${lang}/ -type f -name "*.PPD" \
+      -exec cp {} $out/share/cups/model/UTAX_TA/ \;
+
+    # There are hundreds of filters but they don't differ from each other so we
+    # just pick the first one.
+    mkdir -p "$out/lib/cups/filter/"
+    cp "206ci series/${arch}/${region}/${lang}/kyofilter_B" \
+      $out/lib/cups/filter/
+    chmod a+x $out/lib/cups/filter/kyofilter_B
+  '';
+
+  preFixup = ''
+    # Remove hard coded prefixes
+    for file in $out/share/cups/model/UTAX_TA/*; do
+      substituteInPlace "$file" \
+        --replace /usr/lib/cups/filter/ ""
+    done
+
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath $cups/lib:$gcc/lib \
+      $out/lib/cups/filter/kyofilter_B
+  '';
+
+  meta = with stdenv.lib; {
+    description = "CUPS driver for TA Triumph-Adler printers";
+    homepage = https://www.triumph-adler.de;
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jgeerds ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cf9fed11ae2..33ab532dc7ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14637,6 +14637,8 @@ let
 
   thinkfan = callPackage ../tools/system/thinkfan { };
 
+  triumphAdler = callPackage ../misc/cups/drivers/triumph-adler { };
+
   tup = callPackage ../development/tools/build-managers/tup { };
 
   utf8proc = callPackage ../development/libraries/utf8proc { };
