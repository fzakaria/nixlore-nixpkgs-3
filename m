From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libation: switch to __structuredAttrs and strictDeps; drop unused arg
Date: Sat, 02 Jan 2027 15:38:03 +0000
Message-ID: <610659.patch.2aed608bdbb4@nixpkgs.nixlore.dev>
In-Reply-To: <610659@nixpkgs.nixlore.dev>
References: <610659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610659/commits/2aed608bdbb4f52b6d2af981d7726538acb1e088
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index a0ef69be4d4a..808aee47d3ef 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
@@ -19,6 +18,9 @@ buildDotnetModule (finalAttrs: {
   pname = "libation";
   version = "14.3.7";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "LibationOrg";
     repo = "Libation";
