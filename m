From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] balena-cli: pin to nodejs_24
Date: Wed, 30 Dec 2026 22:40:23 +0000
Message-ID: <609594.patch.27a77141e747@nixpkgs.nixlore.dev>
In-Reply-To: <609594@nixpkgs.nixlore.dev>
References: <609594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609594/commits/27a77141e747814547d6c3d4ee66f5163d098d0a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/balena-io/balena-cli/blob/v26.3.3/package.json
---
 pkgs/by-name/ba/balena-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index fcb6270b9a89..2e3bfb785526 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   versionCheckHook,
   node-gyp,
+  nodejs_24,
   python3,
   udev,
   xcbuild,
@@ -15,6 +16,8 @@ buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
   version = "26.3.3";
 
+  nodejs = nodejs_24;
+
   src = fetchFromGitHub {
     owner = "balena-io";
     repo = "balena-cli";
