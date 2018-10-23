From: "Jakub Skokan" <jakub.skokan@havefun.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Tue, 23 Oct 2018 06:58:59 +0000
Message-ID: <48857.patch.1b1d6c4f18f2@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857/commits/1b1d6c4f18f24cb290cf5488e3848a569ed02942
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 72460d7e00f4..8947ccdd3608 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2305,6 +2305,43 @@ let
      };
   };
 
+  ClusterSSH = buildPerlPackage rec {
+    name = "App-ClusterSSH-4.13.2";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DU/DUNCS/App-ClusterSSH-v4.13.2.tar.gz;
+      sha256 = "0rmk2p3f2wz1h092anidjclh212rv3gxyk0c641qk3frlrjnw6mp";
+    };
+    propagatedBuildInputs = [
+      ExceptionClass FilePath GetoptLong LocaleMaketext Tk TryTiny X11Protocol
+      X11ProtocolOther pkgs.coreutils pkgs.openssh pkgs.xterm
+    ];
+    buildInputs = [
+      FileSlurp FileTemp FileWhich CPANChanges TestPerlTidy TestPod
+      TestPodCoverage Readonly TestDifferences TestDistManifest TestTrap
+    ];
+    preConfigure = ''
+      for fn in bin_PL/* t/external_cluster_command ; do
+        patchShebangs "$fn"
+      done
+    '';
+    postInstall = ''
+      mkdir -p $out/etc/bash_completion.d
+      mv $out/bin/clusterssh_bash_completion.dist \
+         $out/etc/bash_completion.d/clusterssh_bash_completion
+      substituteInPlace $out/etc/bash_completion.d/clusterssh_bash_completion \
+         --replace '/bin/true' '${pkgs.coreutils}/bin/true' \
+         --replace 'grep' '${pkgs.gnugrep}/bin/grep' \
+         --replace 'sed' '${pkgs.gnused}/bin/sed'
+    '';
+    meta = {
+      description = "Cluster administration tool";
+      platforms = [ "x86_64-linux" ];
+      broken = stdenv.lib.versionAtLeast perl.version "5.29";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+      maintainers = [ maintainers.aither ];
+    };
+  };
+
   CodeTidyAll = buildPerlPackage rec {
      name = "Code-TidyAll-0.73";
      src = fetchurl {
