From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] Add nix-serve
Date: Sat, 10 Jan 2015 15:14:30 +0000
Message-ID: <5690.patch.cef8e2df7d59@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/cef8e2df7d59b1fb82e7700284ad202ff8e24317
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 188c038897a5efb9becaefd8d814be67a2171449)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 .../package-management/nix-serve/default.nix  | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix-serve/default.nix

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
new file mode 100644
index 000000000000..9b42a722e96d
--- /dev/null
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, perl, nix, perlPackages }:
+
+let rev = "4c24e3ffa7d267d67d87135e7ac4c9198e449cd3"; in
+
+stdenv.mkDerivation rec {
+  name = "nix-serve-0.1-${lib.substring 0 7 rev}";
+
+  src = fetchFromGitHub {
+    owner = "edolstra";
+    repo = "nix-serve";
+    inherit rev;
+    sha256 = "1c0ip4w00j86412l2qf0dwzjr9jzimiygbx82x15r46kr3cpk7kp";
+  };
+
+  buildInputs = [ perl nix perlPackages.Plack perlPackages.Starman ];
+
+  buildPhase = "true";
+
+  # FIXME: unfortunate cut&paste.
+  installPhase =
+    ''
+      mkdir -p $out/libexec/nix-serve
+      cp nix-serve.psgi $out/libexec/nix-serve/nix-serve.psgi
+
+      mkdir -p $out/bin
+      cat > $out/bin/nix-serve <<EOF
+      #! ${stdenv.shell}
+      PERL5LIB=$PERL5LIB exec ${perlPackages.Starman}/bin/starman $out/libexec/nix-serve/nix-serve.psgi "\$@"
+      EOF
+      chmod +x $out/bin/nix-serve
+    '';
+
+  meta = {
+    homepage = https://github.com/edolstra/nix-serve;
+    description = "A utility for sharing a Nix store as a binary cache";
+    maintainers = [ lib.maintainers.eelco ];
+    license = lib.licenses.gpl3;
+    platforms = nix.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ced0514f648c..bf7c9d3c3189 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12597,6 +12597,8 @@ let
 
   nix-repl = callPackage ../tools/package-management/nix-repl { };
 
+  nix-serve = callPackage ../tools/package-management/nix-serve { };
+
   nut = callPackage ../applications/misc/nut { };
 
   solfege = callPackage ../misc/solfege {
