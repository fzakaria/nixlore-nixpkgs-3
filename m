From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.finufft: fix build
Date: Fri, 25 Dec 2026 18:05:00 +0000
Message-ID: <607325.patch.9f7aedda1012@nixpkgs.nixlore.dev>
In-Reply-To: <607325@nixpkgs.nixlore.dev>
References: <607325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607325/commits/9f7aedda10123784b55abcef579cb784b36049b4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/finufft/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/finufft/default.nix b/pkgs/development/python-modules/finufft/default.nix
index 2a963429d758..7b07bc145778 100644
--- a/pkgs/development/python-modules/finufft/default.nix
+++ b/pkgs/development/python-modules/finufft/default.nix
@@ -44,6 +44,9 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "finufft" ];
 
+  # Pure ctypes wrapper installed without .dist-info metadata
+  dontCheckPythonMetadata = true;
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
