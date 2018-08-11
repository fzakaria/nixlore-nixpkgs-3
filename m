From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ats-pkg init at 3.2.1.8
Date: Sat, 11 Aug 2018 05:04:35 +0000
Message-ID: <44887.patch.709b6ea99e76@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887/commits/709b6ea99e76748107a157d5f189266b2a265618
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ats-pkg/default.nix | 37 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/tools/ats-pkg/default.nix

diff --git a/pkgs/development/tools/ats-pkg/default.nix b/pkgs/development/tools/ats-pkg/default.nix
new file mode 100644
index 000000000000..34971ec71148
--- /dev/null
+++ b/pkgs/development/tools/ats-pkg/default.nix
@@ -0,0 +1,37 @@
+{ mkDerivation, ansi-wl-pprint, base, binary, bytestring, bzlib
+, Cabal, cli-setup, composition-prelude, containers, cpphs
+, dependency, dhall, directory, file-embed, filemanip, filepath
+, http-client, http-client-tls, lzma, microlens, mtl
+, optparse-applicative, parallel-io, process, shake, shake-ats
+, shake-c, shake-ext, stdenv, tar, temporary, text, unix
+, zip-archive, zlib
+}:
+mkDerivation {
+  pname = "ats-pkg";
+  version = "3.2.1.8";
+  src = fetchFromGitHub {
+    owner = "vmchale";
+    repo = "atspkg";
+    rev = "${version}";
+    sha256 = "10ncx90dd4z0hsb0rfr5lvsp8293s8h90k6q0xrfjs67gy0v20c7";
+  };
+  isLibrary = true;
+  isExecutable = true;
+  enableSeparateDataOutput = true;
+  libraryHaskellDepends = [
+    ansi-wl-pprint base binary bytestring bzlib Cabal
+    composition-prelude containers dependency dhall directory
+    file-embed filemanip filepath http-client http-client-tls lzma
+    microlens mtl parallel-io process shake shake-ats shake-c shake-ext
+    tar text unix zip-archive zlib
+  ];
+  libraryToolDepends = [ cpphs ];
+  executableHaskellDepends = [
+    base bytestring cli-setup dependency directory microlens
+    optparse-applicative parallel-io shake shake-ats temporary text
+  ];
+  doHaddock = false;
+  description = "A build tool for ATS";
+  license = stdenv.lib.licenses.bsd3;
+  maintainers = with maintainers; [ vmchale bbarker ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06a7aaa9a68a..247ce8172d83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7921,6 +7921,8 @@ with pkgs;
 
   astyle = callPackage ../development/tools/misc/astyle { };
 
+  ats-pkg = callPackage ../development/tools/ats-pkg { };
+
   awf = callPackage ../development/tools/misc/awf { };
 
   electron = callPackage ../development/tools/electron { };
