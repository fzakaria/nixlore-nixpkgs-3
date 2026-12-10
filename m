From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sonarlint-ls: pin gson and error_prone_annotations to fix unstable mvnHash
Date: Thu, 10 Dec 2026 15:34:10 +0000
Message-ID: <600379.patch.d29d3a025c30@nixpkgs.nixlore.dev>
In-Reply-To: <600379@nixpkgs.nixlore.dev>
References: <600379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600379/commits/d29d3a025c309f7c449289bf41ae0783ecbc6869
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lsp4j-jsonrpc declares gson with a version range and error_prone_annotations
is resolved through several version paths. Maven's range-vs-exact conflict
resolution is non-deterministic: identical fetch runs produced different
dependency sets (gson 2.15.0 vs 2.10.1), so mvnHash differed per run and the
offline build failed with "artifact ... has not been downloaded from it
before" when the fetch had rolled a different branch. Pin both via
dependencyManagement so fetch and offline build resolve identically on every
architecture.

Assisted-By: OpenCode (GLM-5.3-Flash)
---
 pkgs/by-name/so/sonarlint-ls/package.nix      |  8 ++++-
 .../so/sonarlint-ls/pin-transitive-deps.patch | 29 +++++++++++++++++++
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/so/sonarlint-ls/pin-transitive-deps.patch

diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
index 3e8fc95fa3d4..81ae1e32bdad 100644
--- a/pkgs/by-name/so/sonarlint-ls/package.nix
+++ b/pkgs/by-name/so/sonarlint-ls/package.nix
@@ -25,7 +25,13 @@ maven.buildMavenPackage rec {
   };
 
   mvnJdk = jdk17;
-  mvnHash = "sha256-5dBBm9o2bOFnl8gKQuPUV3+nh7qqF9EsCotEMPbqyM0=";
+  mvnHash = "sha256-rDg45amaVjTMJgcAj3pCxzCw97L/4TP+sSb9ziwARZg=";
+
+  # lsp4j-jsonrpc declares gson with a version range and some transitive Google
+  # deps do the same for error_prone_annotations; maven resolves these
+  # non-deterministically (differently between online fetch and offline build),
+  # which makes the fetched dependency set and thus mvnHash unstable.
+  patches = [ ./pin-transitive-deps.patch ];
 
   # Disables failing tests which either need network access or are flaky.
   mvnParameters = lib.escapeShellArgs [
diff --git a/pkgs/by-name/so/sonarlint-ls/pin-transitive-deps.patch b/pkgs/by-name/so/sonarlint-ls/pin-transitive-deps.patch
new file mode 100644
index 000000000000..fbe5583c1074
--- /dev/null
+++ b/pkgs/by-name/so/sonarlint-ls/pin-transitive-deps.patch
@@ -0,0 +1,29 @@
+diff --git a/pom.xml b/pom.xml
+index 5283c40..d62648e 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -48,6 +48,24 @@
+     <sonar.organization>sonarsource</sonar.organization>
+   </properties>
+ 
++  <!-- lsp4j-jsonrpc and some transitive Google deps declare version ranges
++       (e.g. gson [2.9.1,3.0)), which maven resolves non-deterministically and
++       differently online vs offline; pin them to make builds reproducible. -->
++  <dependencyManagement>
++    <dependencies>
++      <dependency>
++        <groupId>com.google.code.gson</groupId>
++        <artifactId>gson</artifactId>
++        <version>2.10.1</version>
++      </dependency>
++      <dependency>
++        <groupId>com.google.errorprone</groupId>
++        <artifactId>error_prone_annotations</artifactId>
++        <version>2.36.0</version>
++      </dependency>
++    </dependencies>
++  </dependencyManagement>
++
+   <dependencies>
+     <!-- Java implementation of VS Code language server protocol -->
+     <dependency>
