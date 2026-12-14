From: "Stanley Chan" <schan@lostsanctum.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sockperf: fix empty version string
Date: Mon, 14 Dec 2026 20:06:13 +0000
Message-ID: <602458.patch.27b4cb2bed74@nixpkgs.nixlore.dev>
In-Reply-To: <602458@nixpkgs.nixlore.dev>
References: <602458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602458/commits/27b4cb2bed7407e989f86d694c3d53da92ae6c58
X-GitHub-Login: happy-dude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sockperf does not output the version string:

```
$ sockperf --version
sockperf, version
   compiled Jan  1 1980, 00:00:00
```

Upstream sockperf autogen.sh writes the version string into
`build/current-version`, which is read by configure.ac. Since
`autoreconfHook` does not run autogen.sh, write the file ourselves.

Add versionCheckHook so the build fails if the version is empty again.

With this change, sockperf outputs its version string:

```
$ sockperf --version
sockperf, version 3.10
   compiled Jan  1 1980, 00:00:00
```

Assisted-by: claude-fable-5-2:high claude-code
Signed-off-by: Stanley Chan <schan@lostsanctum.dev>
---
 pkgs/by-name/so/sockperf/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/so/sockperf/package.nix b/pkgs/by-name/so/sockperf/package.nix
index 129b861d3902..9f1340ff6054 100644
--- a/pkgs/by-name/so/sockperf/package.nix
+++ b/pkgs/by-name/so/sockperf/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   doxygen,
+  versionCheckHook,
   enableTool ? false,
   enableTest ? false,
 }:
@@ -24,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
     doxygen
   ];
 
+  # Upstream autogen.sh writes the version into build/current-version, which
+  # configure.ac reads. autoreconfHook misses this, so write it ourselves.
+  preAutoreconf = ''
+    echo "${finalAttrs.version}" > build/current-version
+  '';
+
   configureFlags = [
     "--enable-doc"
   ]
@@ -32,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Network Benchmarking Utility";
