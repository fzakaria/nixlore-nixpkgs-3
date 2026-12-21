From: "Sirius902" <10891979+Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: drop unused pkgs.path bind mount in updateScript
Date: Mon, 21 Dec 2026 04:24:02 +0000
Message-ID: <605334.patch.3ed1be844a93@nixpkgs.nixlore.dev>
In-Reply-To: <605334@nixpkgs.nixlore.dev>
References: <605334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605334/commits/3ed1be844a9367cd7e97bc22293f0ac45f63fbf1
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of Nix 2.35 this mount causes update scripts to fail if their nixpkgs
isn't copied to the nix store already.

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/tools/build-managers/gradle/update-deps.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
index b31a5c755667..64c141756ac6 100644
--- a/pkgs/development/tools/build-managers/gradle/update-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/update-deps.nix
@@ -5,7 +5,6 @@
   stdenvNoCC,
   writeTextFile,
   writeShellScript,
-  path,
   bubblewrap,
   coreutils,
   curl,
@@ -143,7 +142,7 @@ lib.makeOverridable (
         bwrap \
           --unshare-all --share-net --clearenv --chdir / --setenv HOME /homeless-shelter \
           --tmpfs /home --bind /tmp /tmp --ro-bind /nix /nix --ro-bind /run /run --proc /proc --dev /dev  \
-          --ro-bind ${toString path} ${toString path} --bind "$MITM_CACHE_CERT_DIR" "$MITM_CACHE_CERT_DIR" \
+          --bind "$MITM_CACHE_CERT_DIR" "$MITM_CACHE_CERT_DIR" \
           ${builtins.concatStringsSep " " (map (x: "--setenv ${x} \"\$${x}\"") keep)} \
           --setenv NIX_BUILD_SHELL ${runtimeShell} ${bwrapFlags} ''${BWRAP_FLAGS:-} \
           -- ${nix}/bin/nix-shell --pure --run ${gradleScript} ${nixShellKeep} ${sourceDrvPath}
