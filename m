From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytest-forked: enable tests
Date: Mon, 28 Dec 2026 12:38:30 +0000
Message-ID: <608455.patch.983154c8b786@nixpkgs.nixlore.dev>
In-Reply-To: <608455@nixpkgs.nixlore.dev>
References: <608455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608455/commits/983154c8b786baf0371178b24880c0733e25790a
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Opus 5.5, claude-opus-5-5)
---
 pkgs/development/python-modules/pytest-forked/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
index 03b85efb1c35..b74f8a77ee24 100644
--- a/pkgs/development/python-modules/pytest-forked/default.nix
+++ b/pkgs/development/python-modules/pytest-forked/default.nix
@@ -33,8 +33,6 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [ pytest ];
 
-  doCheck = false; # tests lack compat with recent pytest versions
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
