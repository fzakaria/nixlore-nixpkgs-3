From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] pythonPackages.flexmock: Change 'buildInputs' to 'checkInputs'
Date: Tue, 13 Nov 2018 21:44:47 +0000
Message-ID: <50328.patch.07253bb94118@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/07253bb9411856cad252e6aa0be2575d7cf46a12
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flexmock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flexmock/default.nix b/pkgs/development/python-modules/flexmock/default.nix
index 48882fce9ab2..45ae4e416408 100644
--- a/pkgs/development/python-modules/flexmock/default.nix
+++ b/pkgs/development/python-modules/flexmock/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     sha256 = "fe95c8727f4db73dc8f2f7b4548bffe7992440a965fefd60da291abda5352c2b";
   };
 
-  buildInputs = [ nose pytest ];
+  checkInputs = [ nose pytest ];
 
   meta = with lib; {
     homepage = https://flexmock.readthedocs.io/en/latest/;
