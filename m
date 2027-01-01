From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: fix "no audio system found"
Date: Fri, 01 Jan 2027 10:19:28 +0000
Message-ID: <610099.patch.199bdfcec34d@nixpkgs.nixlore.dev>
In-Reply-To: <610099@nixpkgs.nixlore.dev>
References: <610099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610099/commits/199bdfcec34dbf24e167bf01c86cf76691b79ba7
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to use the `voice` mode the error message "No audio system found. Install ALSA"
popped up (with `Voice mode: On`).
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 7d57f64c848c..c00dfbcec3af 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -83,6 +83,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     cp ${lib.getExe finalAttrs.passthru.vibe-rs} vibe/_bin/vibe-rs
   '';
 
+  # Preserve the dlopen() dependencies that the outer fixup strips from vibe-rs
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath "${lib.makeLibraryPath finalAttrs.passthru.vibe-rs.runtimeDependencies}" "$out/${python3Packages.python.sitePackages}/vibe/_bin/vibe-rs"
+  '';
+
   pythonRelaxDeps = true;
   pythonRemoveDeps = [
     # Not packaged in nixpkgs, and not imported by vibe
