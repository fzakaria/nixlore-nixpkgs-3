From: "Michael Peyton Jones" <me@michaelpj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-cli: init at 0.5.5
Date: Fri, 14 Feb 2020 11:35:06 +0000
Message-ID: <80110.patch.de44fb4e6eaf@nixpkgs.nixlore.dev>
In-Reply-To: <80110@nixpkgs.nixlore.dev>
References: <80110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80110/commits/de44fb4e6eaf124581178e39a5b7c5df76594ff2
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/github-cli/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/version-management/github-cli/default.nix

diff --git a/pkgs/applications/version-management/github-cli/default.nix b/pkgs/applications/version-management/github-cli/default.nix
new file mode 100644
index 000000000000..f97f25bf83fe
--- /dev/null
+++ b/pkgs/applications/version-management/github-cli/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "github-cli";
+  version = "0.5.5";
+
+  src = fetchFromGitHub {
+    owner = "cli";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "0jmkcx95kngzylqhllg33s094rggpsrgky704z8v6j4969xgrfnc";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    # Generating completions as per https://github.com/cli/cli/issues/360#issuecomment-585419936
+    $out/bin/gh completion -s bash > gh.bash    
+    $out/bin/gh completion -s zsh > gh.zsh
+    $out/bin/gh completion -s fish > gh.fish
+    installShellCompletion gh.{bash,fish,zsh}
+  '';
+
+  modSha256 = "0ina3m2ixkkz2fws6ifwy34pmp6kn5s3j7w40alz6vmybn2smy1h";
+
+  meta = with lib; {
+    description = "The GitHub CLI tool";
+    homepage = https://github.com/cli/cli;
+    license = licenses.mit;
+    maintainers = with maintainers; [ michaelpj ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa84cd785fb4..af9e4080b34f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -912,6 +912,8 @@ in
 
   git-town = callPackage ../tools/misc/git-town { };
 
+  github-cli = callPackage ../applications/version-management/github-cli { };
+
   github-changelog-generator = callPackage ../development/tools/github-changelog-generator { };
 
   github-commenter = callPackage ../development/tools/github-commenter { };
