From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gomuks-desktop: make reproducible
Date: Thu, 24 Dec 2026 02:23:39 +0000
Message-ID: <606749.patch.5cf53a1071ae@nixpkgs.nixlore.dev>
In-Reply-To: <606749@nixpkgs.nixlore.dev>
References: <606749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606749/commits/5cf53a1071ae6aae70bdffea303fa0b3be4210b1
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/go/gomuks-desktop/build-timestamp.patch | 13 +++++++++++++
 pkgs/by-name/go/gomuks-desktop/package.nix          |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/go/gomuks-desktop/build-timestamp.patch

diff --git a/pkgs/by-name/go/gomuks-desktop/build-timestamp.patch b/pkgs/by-name/go/gomuks-desktop/build-timestamp.patch
new file mode 100644
index 000000000000..4a55d4a19f8e
--- /dev/null
+++ b/pkgs/by-name/go/gomuks-desktop/build-timestamp.patch
@@ -0,0 +1,13 @@
+diff --git a/forge.config.ts b/forge.config.ts
+index c9636d16..9ec7b70a 100644
+--- a/forge.config.ts
++++ b/forge.config.ts
+@@ -77,7 +77,7 @@ const config: ForgeConfig = {
+ 				tag,
+ 				version: appVersion ?? pkg.version,
+ 				updateChannel,
+-				builtAt: new Date().toISOString(),
++				builtAt: new Date(Number(process.env.SOURCE_DATE_EPOCH) * 1000).toISOString(),
+ 			}
+ 			try {
+ 				await fs.writeFile(path.join(__dirname, "src", "build-info.json"), JSON.stringify(buildInfo))
diff --git a/pkgs/by-name/go/gomuks-desktop/package.nix b/pkgs/by-name/go/gomuks-desktop/package.nix
index 2942eb3ff067..0029dd40b262 100644
--- a/pkgs/by-name/go/gomuks-desktop/package.nix
+++ b/pkgs/by-name/go/gomuks-desktop/package.nix
@@ -34,6 +34,9 @@ buildNpmPackage (finalAttrs: {
 
     # prevent electron forge from signing the app itself
     ./electron-forge-disable-signing.patch
+
+    # make build reproducible by fixing the build time in the binary
+    ./build-timestamp.patch
   ];
 
   nativeBuildInputs = [
