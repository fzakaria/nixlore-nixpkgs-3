From: "Fernando Paredes Garcia" <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] #52728 Compute name from pname and version in palemoon-bin derivative.
Date: Sun, 23 Dec 2018 16:11:24 +0000
Message-ID: <52728.patch.eca11ce229d6@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728/commits/eca11ce229d60a78d80b4bce4eb8d1c51608357e
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/palemoon-bin/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
index c381b933161c..d1bb5e34230c 100644
--- a/pkgs/applications/networking/browsers/palemoon-bin/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
@@ -11,7 +11,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "palemoon-bin-${version}";
+  pname = "palemoon-bin";
+  name = "${pname}-${version}";
   version = "28.6.0.1";
 
   src = fetchurl {
