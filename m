From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prowlarr: add package_info, let Nix handle updates
Date: Fri, 18 Dec 2026 19:58:06 +0000
Message-ID: <604374.patch.7934e246f871@nixpkgs.nixlore.dev>
In-Reply-To: <604374@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374/commits/7934e246f871163a1e3b94d89ed2470321366e0d
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-opus-5-5)
---
 nixos/tests/prowlarr.nix             |  4 ++++
 pkgs/by-name/pr/prowlarr/package.nix | 18 +++++++++++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 7e9a5388f5a4..00c070158c7e 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -25,6 +25,10 @@
       wait_for_prowlarr()
       prowlarr_api("tag", """--json '{"label": "migrated"}'""")
 
+    with subtest("Prowlarr leaves updates to Nix"):
+      status = json.loads(prowlarr_api("system/status"))
+      assert status["packageUpdateMechanism"] == "external", status
+
     with subtest("Prowlarr's state moves to a custom data directory"):
       machine.succeed("systemctl stop prowlarr.service")
       machine.succeed("mv /var/lib/private/prowlarr /srv/prowlarr")
diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
index 21b10435c99f..be56f119708b 100644
--- a/pkgs/by-name/pr/prowlarr/package.nix
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -63,9 +63,21 @@ buildDotnetModule {
   postBuild = ''
     yarn --offline run build --env production
   '';
-  postInstall = ''
-    cp -a -- _output/UI "$out/lib/prowlarr/UI"
-  '';
+  installPath = "${placeholder "out"}/lib/prowlarr/bin";
+
+  postInstall =
+    let
+      packageInfo = writers.writeText "package_info" ''
+        PackageVersion=${version}
+        PackageAuthor=[NixOS](https://nixos.org)
+        UpdateMethod=External
+        UpdateMethodMessage=Prowlarr is managed by Nix. Update it through your system configuration.
+      '';
+    in
+    ''
+      cp -a -- _output/UI "$out/lib/prowlarr/bin/UI"
+      ln -s ${packageInfo} $out/lib/prowlarr/package_info
+    '';
 
   nugetDeps = ./deps.json;
 
