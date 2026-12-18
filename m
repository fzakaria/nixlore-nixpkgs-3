From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] radarr: add package_info, let Nix handle updates
Date: Fri, 18 Dec 2026 19:58:05 +0000
Message-ID: <604374.patch.b8abc92fb6d5@nixpkgs.nixlore.dev>
In-Reply-To: <604374@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374/commits/b8abc92fb6d513725c73d4183af29bf478814f81
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-opus-5-5)
---
 pkgs/by-name/ra/radarr/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
index 485ba66a87f6..c37547fb5d6f 100644
--- a/pkgs/by-name/ra/radarr/package.nix
+++ b/pkgs/by-name/ra/radarr/package.nix
@@ -66,13 +66,24 @@ buildDotnetModule {
   postBuild = ''
     yarn --offline run build --env production
   '';
+  installPath = "${placeholder "out"}/lib/radarr/bin";
+
   postInstall =
+    let
+      packageInfo = writers.writeText "package_info" ''
+        PackageVersion=${version}
+        PackageAuthor=[NixOS](https://nixos.org)
+        UpdateMethod=External
+        UpdateMethodMessage=Radarr is managed by Nix. Update it through your system configuration.
+      '';
+    in
     lib.optionalString withFFmpeg ''
-      rm -- "$out/lib/radarr/ffprobe"
-      ln -s -- "$ffprobe" "$out/lib/radarr/ffprobe"
+      rm -- "$out/lib/radarr/bin/ffprobe"
+      ln -s -- "$ffprobe" "$out/lib/radarr/bin/ffprobe"
     ''
     + ''
-      cp -a -- _output/UI "$out/lib/radarr/UI"
+      cp -a -- _output/UI "$out/lib/radarr/bin/UI"
+      ln -s ${packageInfo} $out/lib/radarr/package_info
     '';
 
   nugetDeps = ./deps.json;
