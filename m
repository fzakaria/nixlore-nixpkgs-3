From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: scripts should all be patches for running on the host
Date: Thu, 17 Dec 2026 12:22:17 +0000
Message-ID: <603662.patch.7699db984001@nixpkgs.nixlore.dev>
In-Reply-To: <603662@nixpkgs.nixlore.dev>
References: <603662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603662/commits/7699db984001233629cd1ba220dd9eb4b8014c57
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index e3cd0c253105..d16cb37dde2e 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -62,6 +62,7 @@ let
       libseccomp,
       knownVulnerabilities ? [ ],
       versionCheckHook,
+      buildPackages,
     }:
     let
       docker-meta = {
@@ -324,6 +325,9 @@ let
         buildPhase = ''
           runHook preBuild
 
+          # stop sleeping and littering stdout for no reason
+          export DISABLE_WARN_OUTSIDE_CONTAINER=1
+
           export GOCACHE="$TMPDIR/go-cache"
 
           # Mimic AUTO_GOPATH
@@ -336,6 +340,9 @@ let
           make dynbinary
         ''
         + lib.optionalString withManPages ''
+          # unset GOOS and GOARCH to run on build host
+          substituteInPlace ./scripts/docs/generate-man.sh --replace-fail "go run" \
+            "CC="${lib.getExe buildPackages.stdenv.cc}" LD="${lib.getExe' buildPackages.stdenv.cc "ld"}" GOOS= GOARCH= go run"
           make manpages
         ''
         + ''
