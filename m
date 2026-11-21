From: "Adam Pyle" <adam@pyle.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos-container: build flake containers straight into their profile
Date: Sat, 21 Nov 2026 10:41:43 +0000
Message-ID: <591238.patch.54f6fbbfc009@nixpkgs.nixlore.dev>
In-Reply-To: <591238@nixpkgs.nixlore.dev>
References: <591238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591238/commits/54f6fbbfc0094d180cdf74545b67ca562a111911
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Antigravity (Gemini Neon)
---
 .../ni/nixos-container/nixos-container.pl     | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index a294a10f5ab2..7f858cc86d7e 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -196,12 +196,14 @@ EOF
     write_file($nixosConfigFile, $nixosConfig);
 }
 
+# Build the flake's system straight into the container's profile. This needs
+# no out-link, so concurrent runs for different containers cannot read each
+# other's build, and the result is rooted by the profile before `nix build`
+# returns.
 sub buildFlake {
-    system("nix", "build", "-o", "$systemPath.tmp", @nixFlags, "--",
-           "$flake#nixosConfigurations.\"$flakeAttr\".config.system.build.toplevel") == 0
-        or die "$0: failed to build container from flake '$flake'\n";
-    $systemPath = readlink("$systemPath.tmp") or die;
-    unlink("$systemPath.tmp");
+    my ($profileDir) = @_;
+    return system("nix", "build", "--no-link", "--profile", "$profileDir/system", @nixFlags, "--",
+                  "$flake#nixosConfigurations.\"$flakeAttr\".config.system.build.toplevel") == 0;
 }
 
 sub clearContainerState {
@@ -298,10 +300,12 @@ if ($action eq "create") {
 
     # Build/set the initial configuration.
     if (defined $flake) {
-        buildFlake();
-    }
-
-    if (defined $systemPath) {
+        buildFlake($profileDir)
+            or do {
+                clearContainerState($profileDir, $gcRootsDir, $root, $confFile);
+                die "$0: failed to build container from flake '$flake'\n";
+            };
+    } elsif (defined $systemPath) {
         system("nix-env", "-p", "$profileDir/system", "--set", $systemPath) == 0
             or do {
                 clearContainerState($profileDir, $gcRootsDir, $root, $confFile);
@@ -481,9 +485,8 @@ elsif ($action eq "update") {
         if (isAtLeast2511($nixpkgsVersion) && evalAttributeFlake("config.boot.isNspawnContainer") ne "true") {
             die "$0: on 25.11 and newer, containers require boot.isNspawnContainer=true. Please set this in $flake";
         }
-        buildFlake();
-        system("nix-env", "-p", "$profileDir/system", "--set", $systemPath) == 0
-            or die "$0: failed to set container configuration\n";
+        buildFlake($profileDir)
+            or die "$0: failed to build container from flake '$flake'\n";
     } else {
 
         my $nixosConfigFile = "$root/etc/nixos/configuration.nix";
