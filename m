From: "Tom Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bash-my-aws: init at 20191231
Date: Wed, 01 Jan 2020 18:47:07 +0000
Message-ID: <76793.patch.e5208af78002@nixpkgs.nixlore.dev>
In-Reply-To: <76793@nixpkgs.nixlore.dev>
References: <76793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76793/commits/e5208af780025f9e5912d080d9fa814677bc62f6
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create bma-init
---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/programs/bash-my-aws.nix   | 25 ++++++++
 pkgs/tools/admin/bash-my-aws/default.nix | 72 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 4 files changed, 100 insertions(+)
 create mode 100644 nixos/modules/programs/bash-my-aws.nix
 create mode 100644 pkgs/tools/admin/bash-my-aws/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 914f9a878b0c..691d10aee164 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -96,6 +96,7 @@
   ./programs/atop.nix
   ./programs/autojump.nix
   ./programs/bash/bash.nix
+  ./programs/bash-my-aws.nix
   ./programs/bcc.nix
   ./programs/browserpass.nix
   ./programs/captive-browser.nix
diff --git a/nixos/modules/programs/bash-my-aws.nix b/nixos/modules/programs/bash-my-aws.nix
new file mode 100644
index 000000000000..15e429a75497
--- /dev/null
+++ b/nixos/modules/programs/bash-my-aws.nix
@@ -0,0 +1,25 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  prg = config.programs;
+  cfg = prg.bash-my-aws;
+
+  initScript = ''
+    eval $(${pkgs.bash-my-aws}/bin/bma-init)
+  '';
+in
+  {
+    options = {
+      programs.bash-my-aws = {
+        enable = mkEnableOption "bash-my-aws";
+      };
+    };
+
+    config = mkIf cfg.enable {
+      environment.systemPackages = with pkgs; [ bash-my-aws ];
+
+      programs.bash.interactiveShellInit = initScript;
+    };
+  }
diff --git a/pkgs/tools/admin/bash-my-aws/default.nix b/pkgs/tools/admin/bash-my-aws/default.nix
new file mode 100644
index 000000000000..315f8dfb37fb
--- /dev/null
+++ b/pkgs/tools/admin/bash-my-aws/default.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, awscli
+, jq
+, fetchgit
+, installShellFiles
+, bashInteractive
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bash-my-aws";
+  version = "20191231";
+
+  src = fetchgit {
+    url = "https://github.com/bash-my-aws/bash-my-aws";
+    rev = "ef93bd1bf8692dc2fe9f475e7c8a309eb25ef7a6";
+    sha256 = "c57e8327a3dfa24f0c40b8c94eab55fa232f87044e7d59f7bc4b40e5012e83ed";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # Why does it propagate packages that are used for testing?
+  propagatedBuildInputs = [
+    awscli
+    jq
+    bashInteractive
+  ];
+  nativeBuildInputs = [ installShellFiles ];
+
+  #Checks are failing due to missing TTY, which won't exist.
+  checkPhase = ''
+    pushd test
+    ./shared-spec.sh
+    ./stack-spec.sh
+    popd
+  '';
+  installPhase=''
+    mkdir -p $out
+    cp -r . $out
+  '';
+  postFixup = ''
+    pushd $out
+    # substituteInPlace scripts/build \
+    #     --replace '~/.bash-my-aws' $out
+    # substituteInPlace scripts/build-completions \
+    #     --replace "{HOME}" $out \
+    #     --replace '~/.bash-my-aws' $out
+    # ./scripts/build
+    # ./scripts/build-completions
+    # substituteInPlace bash_completion.sh \
+    #     --replace "{HOME}" $out \
+    #     --replace .bash-my-aws ""
+    # substituteInPlace bin/bma \
+    #     --replace '~/.bash-my-aws' $out
+    # installShellCompletion --bash --name bash-my-aws.bash bash_completion.sh
+    # chmod +x $out/lib/*
+    # patchShebangs --host $out/lib
+    # cat > $out/bin/bma-init <<EOF
+    # echo source $out/aliases
+    # echo source $out/bash
+    # EOF
+    # chmod +x $out/bin/bma-init
+    popd
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://bash-my-aws.org;
+    description = "CLI commands for AWS";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tomberek ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a4567893b50..350fc954eb5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -769,6 +769,8 @@ in
 
   automirror = callPackage ../tools/misc/automirror { };
 
+  bash-my-aws = callPackage ../tools/admin/bash-my-aws { };
+
   bcachefs-tools = callPackage ../tools/filesystems/bcachefs-tools { };
 
   bitwarden = callPackage ../tools/security/bitwarden { };
