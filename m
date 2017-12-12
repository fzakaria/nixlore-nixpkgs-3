From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/39] keystoneclient: buildInputs -> checkInputs
Date: Tue, 12 Dec 2017 15:18:06 +0000
Message-ID: <32602.patch.0a366504aee9@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/0a366504aee9636212e3f013594800751d295eb4
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keystoneclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keystoneclient/default.nix b/pkgs/development/python-modules/keystoneclient/default.nix
index fd13b5367ed0..5a364ffed2a5 100644
--- a/pkgs/development/python-modules/keystoneclient/default.nix
+++ b/pkgs/development/python-modules/keystoneclient/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   PBR_VERSION = "${version}";
 
-  buildInputs = [
+  checkInputs = [
     pbr testtools testresources testrepository requests-mock fixtures openssl
     oslotest pep8
   ];
