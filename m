From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudfoundry-cli: init at 6.32.0
Date: Fri, 24 Nov 2017 13:44:51 +0000
Message-ID: <32003.patch.77a3331a10da@nixpkgs.nixlore.dev>
In-Reply-To: <32003@nixpkgs.nixlore.dev>
References: <32003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32003/commits/77a3331a10daa985452a65c4313730c743c184ef
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/cloudfoundry-cli/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/cloudfoundry-cli/default.nix

diff --git a/pkgs/development/tools/cloudfoundry-cli/default.nix b/pkgs/development/tools/cloudfoundry-cli/default.nix
new file mode 100644
index 000000000000..fc085b3e5ea5
--- /dev/null
+++ b/pkgs/development/tools/cloudfoundry-cli/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, buildGoPackage, fetchFromGitHub, go }:
+
+buildGoPackage rec {
+  name = "cloudfoundry-cli-${version}";
+  version = "6.32.0";
+
+  goPackagePath = "code.cloudfoundry.org/cli";
+
+  subPackages = [ "." ];
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "cloudfoundry-attic";
+    repo = "cli-with-i18n";
+    sha256 = "16r8zvahn4b98krmyb8zq9370i6572dhz88bfxb3fnddcv6zy1ng";
+  };
+
+  outputs = [ "out" ];
+
+  buildFlagsArray = ''
+    -ldflags= -X ${goPackagePath}/version.binaryVersion=${version}
+  '';
+
+  installPhase = ''
+    install -Dm555 go/bin/cli "$out/bin/cf"
+    remove-references-to -t ${go} "$out/bin/cf"
+    install -Dm444 -t "$out/share/bash-completion/completions/" "$src/ci/installers/completion/cf"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "The official command line client for Cloud Foundry";
+    homepage = https://github.com/cloudfoundry/cli;
+    maintainers = with maintainers; [ ris ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a457769ff3e7..a039a3b10749 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7089,6 +7089,8 @@ with pkgs;
 
   "cl-launch" = callPackage ../development/tools/misc/cl-launch {};
 
+  cloudfoundry-cli = callPackage ../development/tools/cloudfoundry-cli { };
+
   coan = callPackage ../development/tools/analysis/coan { };
 
   compile-daemon = callPackage ../development/tools/compile-daemon { };
