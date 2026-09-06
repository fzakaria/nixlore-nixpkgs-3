From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.chardet: fix riscv64-linux build
Date: Sun, 06 Sep 2026 18:56:47 +0000
Message-ID: <560645.patch.8ac06e39bc8a@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645/commits/8ac06e39bc8ac32779be4bb2906dc967c21960be
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chardet/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/chardet/default.nix b/pkgs/development/python-modules/chardet/default.nix
index 1e6bf432037e..a63135a081bf 100644
--- a/pkgs/development/python-modules/chardet/default.nix
+++ b/pkgs/development/python-modules/chardet/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   hatch-vcs,
@@ -34,6 +35,9 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  # random tests exceed the upstream 60s timeout on slow hardware
+  pytestFlags = lib.optionals stdenv.hostPlatform.isRiscV64 [ "--timeout=600" ];
+
   disabledTests = [
     # flaky; https://github.com/chardet/chardet/issues/256
     "test_detect_all_and_detect_one_should_agree"
