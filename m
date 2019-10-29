From: "Kloenk" <kloenk@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onefetch: init at 1.7.0
Date: Tue, 29 Oct 2019 14:01:35 +0000
Message-ID: <72254.patch.2a9b328cf9da@nixpkgs.nixlore.dev>
In-Reply-To: <72254@nixpkgs.nixlore.dev>
References: <72254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72254/commits/2a9b328cf9da655aa79186e214a67416aabe3867
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 10 ++++++++
 pkgs/tools/misc/onefetch/default.nix | 35 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/misc/onefetch/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8e2bda71dc02..4bc6c6df9a7b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3484,6 +3484,16 @@
     github = "klntsky";
     githubId = 18447310;
   };
+  kloenk = {
+    email = "kloenk@kloenk.de";
+    name = "Kloenk";
+    github = "Kloenk";
+    githubId = 12898828;
+    keys = [{
+      longkeyid = "ed25519/0xB92445CFC9546F9D";
+      fingerprint = "6881 5A95 D715 D429 659B  48A4 B924 45CF C954 6F9D";
+    }];
+  };
   kmeakin = {
     email = "karlwfmeakin@gmail.com";
     name = "Karl Meakin";
diff --git a/pkgs/tools/misc/onefetch/default.nix b/pkgs/tools/misc/onefetch/default.nix
new file mode 100644
index 000000000000..ea681067a5ec
--- /dev/null
+++ b/pkgs/tools/misc/onefetch/default.nix
@@ -0,0 +1,35 @@
+{
+    cargo
+  , makeRustPlatform
+  , fetchFromGitHub
+  , lib
+  , ...
+}:
+
+let
+  rustPlatform = makeRustPlatform {
+    rustc = cargo;
+    cargo = cargo;
+  };
+in
+  rustPlatform.buildRustPackage rec {
+    name = "onefetch-${version}";
+    version = "1.7.0";
+    
+    src = fetchFromGitHub {
+      owner = "o2sh";
+      repo = "onefetch";
+      rev = version;
+      sha256 = "1p16mg4ak9ppx3y11l3r4y6356drwhnmrlxsaqx01n53ii5ij9kg";
+    };
+    cargoSha256 = "0cpfjxn6nqsrnmgvjzr17n6xbbyfl9c91d5kbrmxb6jyig98k6aq";
+    buildInputs = [ ];
+    CARGO_HOME = "$(mktemp -d cargo-home.XXX)";
+
+    meta = with lib; {
+      homepage = https://github.com/o2sh/onefetch;
+      description = ''Displays information about your Git project directly on your terminal'';
+      license = licenses.mit;
+      maintainers = with maintainers; [ kloenk ];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58f114d1b1ae..0110f1694795 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5022,6 +5022,8 @@ in
 
   neofetch = callPackage ../tools/misc/neofetch { };
 
+  onefetch = callPackage ../tools/misc/onefetch { };
+
   nerdfonts = callPackage ../data/fonts/nerdfonts { };
 
   nestopia = callPackage ../misc/emulators/nestopia { };
