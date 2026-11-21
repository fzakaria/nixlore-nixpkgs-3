From: "Adam Pyle" <adam@pyle.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos-container: pass gcroots dir to clearContainerState on create
Date: Sat, 21 Nov 2026 10:41:42 +0000
Message-ID: <591238.patch.ccac809ff11d@nixpkgs.nixlore.dev>
In-Reply-To: <591238@nixpkgs.nixlore.dev>
References: <591238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591238/commits/ccac809ff11d5ad15d2bc53382972874c4a910be
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/by-name/ni/nixos-container/nixos-container.pl | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index 1ff84afe5b35..a294a10f5ab2 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -294,6 +294,7 @@ if ($action eq "create") {
     mkpath($profileDir, 0, 0700);
     $profileDir = "$profileDir/$containerName";
     mkpath($profileDir, 0, 0755);
+    my $gcRootsDir = "/nix/var/nix/gcroots/per-container/$containerName";
 
     # Build/set the initial configuration.
     if (defined $flake) {
@@ -303,7 +304,7 @@ if ($action eq "create") {
     if (defined $systemPath) {
         system("nix-env", "-p", "$profileDir/system", "--set", $systemPath) == 0
             or do {
-                clearContainerState($profileDir, "$profileDir/$containerName", $root, $confFile);
+                clearContainerState($profileDir, $gcRootsDir, $root, $confFile);
                 die "$0: failed to set initial container configuration\n";
             };
     } else {
@@ -317,7 +318,7 @@ if ($action eq "create") {
                "-I", "nixos-config=$nixosConfigFile", "-f", "$nixenvF",
                "--set", "-A", "system", @nixFlags) == 0
             or do {
-                clearContainerState($profileDir, "$profileDir/$containerName", $root, $confFile);
+                clearContainerState($profileDir, $gcRootsDir, $root, $confFile);
                 die "$0: failed to build initial container configuration\n"
             };
     }
