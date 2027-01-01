From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] hekatomb: relax pycryptodomex
Date: Fri, 01 Jan 2027 23:56:39 +0000
Message-ID: <610364.patch.7b076f2ab30a@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/7b076f2ab30a6b49c361539e4c1c73f938ab5042
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hekatomb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/hekatomb/package.nix b/pkgs/by-name/he/hekatomb/package.nix
index af138d117a1a..7b3ab9a6e91d 100644
--- a/pkgs/by-name/he/hekatomb/package.nix
+++ b/pkgs/by-name/he/hekatomb/package.nix
@@ -19,6 +19,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "chardet"
     "impacket"
+    "pycryptodomex"
   ];
 
   build-system = with python3.pkgs; [ poetry-core ];
