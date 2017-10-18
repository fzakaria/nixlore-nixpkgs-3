From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fierce: init at 0.9.9-1kali4
Date: Wed, 18 Oct 2017 15:05:50 +0000
Message-ID: <30542.patch.aec553255bc9@nixpkgs.nixlore.dev>
In-Reply-To: <30542@nixpkgs.nixlore.dev>
References: <30542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30542/commits/aec553255bc930096683cbf12c73e21d233287c1
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fierce/default.nix | 34 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/security/fierce/default.nix

diff --git a/pkgs/tools/security/fierce/default.nix b/pkgs/tools/security/fierce/default.nix
new file mode 100644
index 000000000000..24aefdee74a5
--- /dev/null
+++ b/pkgs/tools/security/fierce/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, makeWrapper, perl, perlPackages }:
+
+stdenv.mkDerivation rec {
+  name = "fierce-${version}";
+  version = "0.9.9-1kali4";
+
+  src = fetchurl {
+    url = "http://git.kali.org/gitweb/?p=packages/fierce.git;a=snapshot;h=3bb8050c1e1ebdb1090e103a494c8b1fc0928509;sf=tgz";
+    name = "${name}.tar.gz";
+    sha256 = "0ikiqlajivxybvbgmhsl767m5j1hqaggxic3yfzp8vk1d3mpbhy7";
+  };
+
+  buildInputs = [ perl ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace fierce.pl --replace hosts.txt "$out/share/hosts.txt"
+  '';
+
+  installPhase = ''
+    install -vD fierce.pl $out/bin/fierce
+    install -vD hosts.txt -t $out/share
+    wrapProgram "$out/bin/fierce" --set PERL5LIB \
+      "${with perlPackages; stdenv.lib.makePerlPath [ NetDNS ]}"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/mschwager/fierce;
+    description = "DNS reconnaissance tool for locating non-contiguous IP space";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.globin ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a9bd99f1c56..03d9a403c6b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2013,6 +2013,8 @@ with pkgs;
 
   flashbench = callPackage ../os-specific/linux/flashbench { };
 
+  fierce = callPackage ../tools/security/fierce { };
+
   figlet = callPackage ../tools/misc/figlet { };
 
   file = callPackage ../tools/misc/file { };
