From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] csharprepl: 0.6.7 -> 0.9.4
Date: Sun, 27 Dec 2026 21:36:41 +0000
Message-ID: <608232.patch.0c61b8549fc8@nixpkgs.nixlore.dev>
In-Reply-To: <608232@nixpkgs.nixlore.dev>
References: <608232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608232/commits/0c61b8549fc837ce1c6a46dfd461c1194cd6a9be
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharprepl/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cs/csharprepl/package.nix b/pkgs/by-name/cs/csharprepl/package.nix
index fe0e76f7c63b..41d917ef01d8 100644
--- a/pkgs/by-name/cs/csharprepl/package.nix
+++ b/pkgs/by-name/cs/csharprepl/package.nix
@@ -6,14 +6,14 @@
 
 buildDotnetGlobalTool {
   pname = "csharprepl";
-  nugetName = "CSharpRepl";
-  version = "0.6.7";
+  nugetName = "CSharpRepl.any";
+  version = "0.9.4";
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
   # We're using an SDK here because it's a REPL, and it requires an SDK instead of a runtime
-  dotnet-runtime = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.sdk_11_0;
 
-  nugetHash = "sha256-a0CiU3D6RZp1FF459NIUUry5TFRDgm4FRhqJZNAGYWs=";
+  nugetHash = "sha256-RZzJLGyHetNw6yt9ZKNjky0XvC2cZ8j8l64ub3dlMvk=";
 
   meta = {
     description = "C# REPL with syntax highlighting";
