From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] spidermonkey: enable strictDeps
Date: Mon, 28 Dec 2026 15:59:30 +0000
Message-ID: <608549.patch.8c908ce33826@nixpkgs.nixlore.dev>
In-Reply-To: <608549@nixpkgs.nixlore.dev>
References: <608549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608549/commits/8c908ce33826b27552c41cab343dba546eec7852
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 623c977fbfd3..3621597ef75b 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -98,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
     buildPackages.stdenv.cc
   ];
 
+  strictDeps = true;
+
   setOutputFlags = false; # Configure script only understands --includedir
 
   configureFlags = [
