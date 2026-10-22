From: "Ross Schulman" <ross@rbs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yoke: init at v0.22.2
Date: Thu, 22 Oct 2026 00:08:49 +0000
Message-ID: <577127.patch.c14cf88d2b33@nixpkgs.nixlore.dev>
In-Reply-To: <577127@nixpkgs.nixlore.dev>
References: <577127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577127/commits/c14cf88d2b338825434f9a858b64bb6f1c616c5f
X-GitHub-Login: rschulman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022000849.lL6vCfQSxGSJ9BYkP22q1G1W5iwJWjSgreq47_eClrQ@z>

---
 pkgs/by-name/yo/yoke/package.nix   | 47 ++++++++++++++++++++++++++++++
 pkgs/by-name/yo/yoke/version.patch | 20 +++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/yo/yoke/package.nix
 create mode 100644 pkgs/by-name/yo/yoke/version.patch

diff --git a/pkgs/by-name/yo/yoke/package.nix b/pkgs/by-name/yo/yoke/package.nix
new file mode 100644
index 000000000000..238b0cdd3023
--- /dev/null
+++ b/pkgs/by-name/yo/yoke/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGo127Module,
+  replaceVars,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "yoke";
+  version = "0.22.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yokecd";
+    repo = "yoke";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0wRdAK4RBFDXkuoA0Vw/DPQkn9QgP7Khqw5Cew7CSRw=";
+  };
+
+  subPackages = [
+    "cmd/yoke"
+    "cmd/atc-installer"
+    "cmd/atc"
+    "cmd/helm2go"
+    "cmd/yokecd"
+    "cmd/yokecd-installer"
+  ];
+  vendorHash = "sha256-bShlgi7ZFSjtiNdq8WWHvly/B/jnGuk+w6Z8f3PSSRw=";
+
+  # Yoke's test suite involves spinning up a mini kubernetes cluster using `kind`
+  # so we disable it.
+  doCheck = false;
+  patches = [
+    # patch out debug.ReadBuildInfo since version information is not available with buildGoModule
+    (replaceVars ./version.patch {
+      version = finalAttrs.version;
+    })
+  ];
+
+  meta = {
+    homepage = "https://yokecd.github.io/";
+    license = lib.licenses.mit;
+    description = "Infrastructure-as-code package deployer for Kubernetes";
+    maintainers = with lib.maintainers; [ rschulman ];
+  };
+})
diff --git a/pkgs/by-name/yo/yoke/version.patch b/pkgs/by-name/yo/yoke/version.patch
new file mode 100644
index 000000000000..161bd2d21c00
--- /dev/null
+++ b/pkgs/by-name/yo/yoke/version.patch
@@ -0,0 +1,20 @@
+diff --git a/internal/debug.go b/internal/debug.go
+index 05aa240..019654f 100644
+--- a/internal/debug.go
++++ b/internal/debug.go
+@@ -33,14 +33,5 @@ func DebugTimer(ctx context.Context, msg string) func() {
+ var Info, _ = debug.ReadBuildInfo()
+ 
+ func GetYokeVersion() string {
+-	const path = "github.com/yokecd/yoke"
+-	if Info.Main.Path == path {
+-		return Info.Main.Version
+-	}
+-	for _, dep := range Info.Deps {
+-		if dep.Path == path {
+-			return dep.Version
+-		}
+-	}
+-	return "(unknown?)"
++	return "@version@"
+ }
