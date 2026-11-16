From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rpgframework: init at 5.6.1
Date: Mon, 16 Nov 2026 21:21:18 +0000
Message-ID: <589177.patch.84da4632f6ff@nixpkgs.nixlore.dev>
In-Reply-To: <589177@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177/commits/84da4632f6ff2ab879f5beff3252739e270c39bb
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpgframework/package.nix | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/rp/rpgframework/package.nix

diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
new file mode 100644
index 000000000000..aa37f122eabd
--- /dev/null
+++ b/pkgs/by-name/rp/rpgframework/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromBitbucket,
+  maven,
+}:
+maven.buildMavenPackage (finalAttrs: {
+  pname = "rpgframework";
+  version = "5.6.1";
+
+  src = fetchFromBitbucket {
+    owner = "rpgframework-cloud";
+    repo = "rpgframework";
+    tag = toString finalAttrs.version;
+    hash = "sha256-1saqFKaUVDcH4BPvZrmxcvb1GN/4OG+32U1m97n60Vc=";
+  };
+
+  mvnHash = "sha256-KBxXh6Ap+MxS+rD+YVsViz2P40zJFFOwn4nGDrfCrcM=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/java
+    find . -type f -path '*/target/*.jar' \
+      ! -name '*-sources.jar' \
+      ! -name '*-javadoc.jar' \
+      ! -name 'original-*.jar' \
+      -exec install -Dm644 -t $out/share/java {} +
+
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "RPGFramework - A roleplaying toolset";
+    homepage = "https://www.rpgframework.de";
+    downloadPage = "https://bitbucket.org/rpgframework-cloud/rpgframework/src/master/";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
