From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.anthropic: enable building in sandbox for Darwin
Date: Sun, 27 Dec 2026 02:11:43 +0000
Message-ID: <607860.patch.2fd6003df21a@nixpkgs.nixlore.dev>
In-Reply-To: <607860@nixpkgs.nixlore.dev>
References: <607860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607860/commits/2fd6003df21ad6b9e48164c48f9215f28fbeeb0d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anthropic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index bdd5a4ea25c4..762819f893d7 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -140,6 +140,9 @@ buildPythonPackage (finalAttrs: {
     "-Wignore::DeprecationWarning"
   ];
 
+  # Enable building in the sandbox
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Anthropic's safety-first language model APIs";
     homepage = "https://github.com/anthropics/anthropic-sdk-python";
