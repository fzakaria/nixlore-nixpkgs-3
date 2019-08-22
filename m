From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Remove the `--exitfirst` from `pytest` call
Date: Thu, 22 Aug 2019 06:35:55 +0000
Message-ID: <67233.patch.608a33b5c833@nixpkgs.nixlore.dev>
In-Reply-To: <67233@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233/commits/608a33b5c833f72e0786f1fdf974a6356570be08
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/stig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
index bfdc1edd8e95..2fea5777d481 100644
--- a/pkgs/applications/networking/p2p/stig/default.nix
+++ b/pkgs/applications/networking/p2p/stig/default.nix
@@ -39,7 +39,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   checkPhase = ''
-    pytest --exitfirst tests
+    pytest tests
   '';
 
   meta = with lib; {
