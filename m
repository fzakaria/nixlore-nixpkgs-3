From: "Arnar Gauti Ingason" <arnari@wuxinextcode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okta-aws: init at 2.0.4
Date: Sat, 14 Sep 2019 19:36:18 +0000
Message-ID: <68816.patch.63dd74262447@nixpkgs.nixlore.dev>
In-Reply-To: <68816@nixpkgs.nixlore.dev>
References: <68816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68816/commits/63dd742624474684a43111788cbd161f5c06eed8
X-GitHub-Login: arnarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++
 pkgs/tools/security/okta-aws/builder.sh  | 95 ++++++++++++++++++++++++
 pkgs/tools/security/okta-aws/default.nix | 33 ++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 4 files changed, 136 insertions(+)
 create mode 100755 pkgs/tools/security/okta-aws/builder.sh
 create mode 100644 pkgs/tools/security/okta-aws/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fe6b51c0259a..56b6830a2193 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -554,6 +554,12 @@
     githubId = 1296771;
     name = "Anders Riutta";
   };
+  arnarg = {
+    email = "arnarg@fastmail.com";
+    github = "arnarg";
+    githubId = 1291396;
+    name = "Arnar Ingason";
+  };
   arobyn = {
     email = "shados@shados.net";
     github = "shados";
diff --git a/pkgs/tools/security/okta-aws/builder.sh b/pkgs/tools/security/okta-aws/builder.sh
new file mode 100755
index 000000000000..fe3453c4aa4a
--- /dev/null
+++ b/pkgs/tools/security/okta-aws/builder.sh
@@ -0,0 +1,95 @@
+source $stdenv/setup
+
+buildPhase() {
+  mvn package
+}
+
+# okta-aws-cli-assume-role repository doesn't have any of the scripts that
+# should be put in bin/. There is a install.sh script that creates them but
+# it also downloads a pre-compiled jar that we previously built from source.
+# Instead I copied the script creation steps from install.sh and run that in
+# installPhase.
+installPhase() {
+  mkdir -p $out/bin
+  mkdir -p $out/share
+
+  # Install compiled JAR file
+  cp ./target/okta-aws-cli-$version.jar $out/share/
+  ln -s okta-aws-cli-$version.jar $out/share/okta-aws-cli.jar
+
+  # Create bash functions
+  bash_functions="$out/bash_functions"
+  cat <<EOF >>"${bash_functions}"
+#OktaAWSCLI
+function okta-aws {
+    $out/bin/withokta "aws --profile \$1" "\$@"
+}
+EOF
+  
+  # Create fish shell functions
+  fishFunctionsDir="$out/fish_functions"
+  mkdir -p "${fishFunctionsDir}"
+  cat <<EOF >"${fishFunctionsDir}/okta-aws.fish"
+function okta-aws
+    $out/bin/withokta "aws --profile \$argv[1]" \$argv
+end
+EOF
+
+  # Suppress "Your profile name includes a 'profile ' prefix" warnings
+  # from AWS Java SDK (Resolves https://github.com/oktadeveloper/okta-aws-cli-assume-role/issues/233)
+  loggingProperties="$out/logging.properties"
+  cat <<EOF >"${loggingProperties}"
+com.amazonaws.auth.profile.internal.BasicProfileConfigLoader = NONE
+EOF
+
+  # Create withokta command
+  cat <<EOF >"$out/bin/withokta"
+#!/bin/bash
+export PATH=@jre@/bin:@awscli@/bin:\$PATH
+command="\$1"
+profile=\$2
+shift;
+shift;
+if [ "\$3" == "logout" ]
+then
+    command="logout"
+fi
+env OKTA_PROFILE=\$profile java \
+    -Djava.util.logging.config.file=$out/logging.properties \
+    -classpath $out/share/okta-aws-cli.jar \
+    com.okta.tools.WithOkta \$command "\$@"
+EOF
+  chmod +x "$out/bin/withokta"
+
+  # Create okta-credential_process command
+  cat <<EOF >"$out/bin/okta-credential_process"
+#!/bin/bash
+export PATH=@jre@/bin:@awscli@/bin:\$PATH
+roleARN="\$1"
+shift;
+env OKTA_AWS_ROLE_TO_ASSUME="\$roleARN" \
+    java -classpath $out/share/okta-aws-cli.jar com.okta.tools.CredentialProcess
+EOF
+  chmod +x "$out/bin/okta-credential_process"
+
+  # Create okta-listroles command
+  cat <<EOF >"$out/bin/okta-listroles"
+#!/bin/bash
+export PATH=@jre@/bin:@awscli@/bin:\$PATH
+java -classpath $out/share/okta-aws-cli.jar com.okta.tools.ListRoles
+EOF
+  chmod +x "$out/bin/okta-listroles"
+
+  # awscli
+  cat <<EOF >"$out/bin/awscli"
+#!/bin/bash
+export PATH=@jre@/bin:@awscli@/bin:\$PATH
+$out/bin/withokta aws default "$@"
+EOF
+  chmod +x "$out/bin/awscli"
+
+  # Run postInstall hook
+  runHook postInstall
+}
+
+genericBuild
diff --git a/pkgs/tools/security/okta-aws/default.nix b/pkgs/tools/security/okta-aws/default.nix
new file mode 100644
index 000000000000..da36c029c513
--- /dev/null
+++ b/pkgs/tools/security/okta-aws/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, awscli, jdk11, maven, ... }:
+
+stdenv.mkDerivation rec {
+  name = "okta-aws-${version}";
+  version = "2.0.4";
+
+  src = fetchFromGitHub {
+    owner = "oktadeveloper";
+    repo = "okta-aws-cli-assume-role";
+    rev = "v${version}";
+    sha256 = "0dp4ychyqsz9vyplk416xl4x6b7zqf7zsjyybg53rxjw5h85640r";
+  };
+
+  buildInputs = [ (maven.override {jdk = jdk11;}) ];
+
+  builder = ./builder.sh;
+
+  postInstall = ''
+    export jre=${jdk11}
+    export awscli=${awscli}
+    substituteAllInPlace $out/bin/withokta
+    substituteAllInPlace $out/bin/okta-credential_process
+    substituteAllInPlace $out/bin/okta-listroles
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Okta AWS CLI Assume Role Tool";
+    homepage = "https://github.com/oktadeveloper/okta-aws-cli-assume-role";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ arnarg ];
+    platforms = platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1232de16e99..6ac39f86eac3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -679,6 +679,8 @@ in
 
   aws-okta = callPackage ../tools/security/aws-okta { };
 
+  okta-aws = callPackage ../tools/security/okta-aws { };
+
   aws-rotate-key = callPackage ../tools/admin/aws-rotate-key { };
 
   aws_shell = pythonPackages.callPackage ../tools/admin/aws_shell { };
