From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mailmerge: fix build
Date: Sun, 27 Dec 2026 04:02:14 +0000
Message-ID: <607891.patch.361ea25d4bdf@nixpkgs.nixlore.dev>
In-Reply-To: <607891@nixpkgs.nixlore.dev>
References: <607891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607891/commits/361ea25d4bdf682a5cfab07448ceda1aa3e6571c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/mailmerge/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mailmerge/default.nix b/pkgs/development/python-modules/mailmerge/default.nix
index b133cbef56cf..c4c886c30394 100644
--- a/pkgs/development/python-modules/mailmerge/default.nix
+++ b/pkgs/development/python-modules/mailmerge/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildPythonApplication,
+  buildPythonPackage,
   fetchFromGitHub,
   pythonImportsCheckHook,
   pytestCheckHook,
@@ -12,7 +12,7 @@
   freezegun,
   pytest-mock,
 }:
-buildPythonApplication (finalAttrs: {
+buildPythonPackage (finalAttrs: {
   pname = "mailmerge";
   version = "2.3.0";
   pyproject = true;
