From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sympy: enable for python3
Date: Tue, 04 Nov 2014 19:21:38 +0000
Message-ID: <4835.patch.fb862e290263@nixpkgs.nixlore.dev>
In-Reply-To: <4835@nixpkgs.nixlore.dev>
References: <4835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4835/commits/fb862e2902636c082a6d808ebb99072086e2a78d
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.
---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7d71f4f4e0e0..4ddbe5a32354 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8286,7 +8286,6 @@ let
 
   sympy = buildPythonPackage rec {
     name = "sympy-0.7.5";
-    disabled = isPy34;  # some tests fail
 
     src = pkgs.fetchurl {
       url    = "https://pypi.python.org/packages/source/s/sympy/${name}.tar.gz";
