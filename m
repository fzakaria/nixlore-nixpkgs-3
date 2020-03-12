From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] octoprint.python.pkgs.psucontrol: 0.1.8 -> 0.1.9
Date: Thu, 12 Mar 2020 10:06:22 +0000
Message-ID: <82392.patch.68cb570a92ac@nixpkgs.nixlore.dev>
In-Reply-To: <82392@nixpkgs.nixlore.dev>
References: <82392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82392/commits/68cb570a92ac697a12e26c9fa89ceb9e88102287
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index 2b7c928a474d..5e57d80bd5d9 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -1,6 +1,6 @@
 { pkgs }:
 
-with pkgs; 
+with pkgs;
 
 self: super: let
   buildPlugin = args: self.buildPythonPackage (args // {
@@ -146,13 +146,13 @@ in {
 
   psucontrol = buildPlugin rec {
     pname = "PSUControl";
-    version = "0.1.8";
+    version = "0.1.9";
 
     src = fetchFromGitHub {
       owner = "kantlivelong";
       repo = "OctoPrint-${pname}";
       rev = version;
-      sha256 = "0aj38d7b7d5pzmzq841pip18cpg18wy2vrxq2nd13875597y54b8";
+      sha256 = "1cn009bdgn6c9ba9an5wfj8z02wi0xcsmbhkqggiqlnqy1fq45ca";
     };
 
     preConfigure = ''
