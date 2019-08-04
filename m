From: "Matthieu Coudron" <coudron@iij.ad.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use pname
Date: Sun, 04 Aug 2019 15:05:54 +0000
Message-ID: <65949.patch.b435f9449a95@nixpkgs.nixlore.dev>
In-Reply-To: <65949@nixpkgs.nixlore.dev>
References: <65949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65949/commits/b435f9449a955891745cc6017f603adaa843ae20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inputmethods/ibus-engines/ibus-typing-booster/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
index 36f43e768f42..2ee6944eeb3b 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
@@ -12,7 +12,7 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "ibus-typing-booster-${version}";
+  pname = "ibus-typing-booster";
   version = "2.6.4";
 
   src = fetchFromGitHub {
