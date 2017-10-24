From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skktools: hotfix for pr-skktools-init
Date: Tue, 24 Oct 2017 20:18:53 +0000
Message-ID: <30778.patch.ab25025ce627@nixpkgs.nixlore.dev>
In-Reply-To: <30778@nixpkgs.nixlore.dev>
References: <30778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30778/commits/ab25025ce6277cb2f8091d1476f996eb55fe3cfd
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/skk/skktools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/skk/skktools/default.nix b/pkgs/tools/inputmethods/skk/skktools/default.nix
index 30f39d101166..8661da66b92a 100644
--- a/pkgs/tools/inputmethods/skk/skktools/default.nix
+++ b/pkgs/tools/inputmethods/skk/skktools/default.nix
@@ -9,7 +9,7 @@
 # - We for the moment do not package them to keep the dependencies slim.
 #   Probably, shall package the newer tools as skktools-extra in the future.
 stdenv.mkDerivation rec {
-  name = "skktools";
+  name = "skktools-${version}";
   version = "1.3.3";
   src = fetchFromGitHub {
     owner = "skk-dev";
