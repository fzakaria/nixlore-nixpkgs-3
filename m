From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-unicorn: include explicit dependency on python 2 during build
Date: Sun, 10 Sep 2017 13:08:03 +0000
Message-ID: <29200.patch.6935a05567f4@nixpkgs.nixlore.dev>
In-Reply-To: <29200@nixpkgs.nixlore.dev>
References: <29200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29200/commits/6935a05567f4451c9b7f2d40125fe2df74459c43
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... even (or rather: specifically) when building for Python 3.

As noted in the COMPILE instructions:

https://github.com/unicorn-engine/unicorn/blob/363cbacee4c54051bc9a8e717ccbbcb276c1356d/docs/COMPILE-NIX.md

> Unicorn requires Python 2.x to compile.
---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 590dd3633941..36f373f7d5d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27498,6 +27498,7 @@ EOF
       sha256 = "0a5b4vh734b3wfkgapzzf8x18rimpmzvwwkly56da84n27wfw9bg";
     };
     setupPyBuildFlags = [ "--plat-name" "linux" ];
+    buildInputs = [ pkgs.python2 ];
     meta = with pkgs.stdenv.lib; {
       description = "Unicorn CPU emulator engine";
       homepage = "http://www.unicorn-engine.org/";
