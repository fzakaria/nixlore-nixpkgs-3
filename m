From: "Zack Grannan" <zgrannan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Use glib instead of gtk3
Date: Wed, 08 Aug 2018 01:12:30 +0000
Message-ID: <44652.patch.cd541bd929b6@nixpkgs.nixlore.dev>
In-Reply-To: <44652@nixpkgs.nixlore.dev>
References: <44652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44652/commits/cd541bd929b619f4ea609210f234368601edc901
X-GitHub-Login: zgrannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/skypeforlinux/default.nix  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index ae94415f5726..c05c348a5b64 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -68,9 +68,10 @@ in stdenv.mkDerivation {
 
   inherit src;
 
-  nativeBuildInputs = [ wrapGAppsHook ];
+  # For setup hook populating GSETTINGS_SCHEMA_PATH
+  nativeBuildInputs = [ wrapGAppsHook glib ];
 
-  buildInputs = [ dpkg gtk3 ];
+  buildInputs = [ dpkg ];
 
   unpackPhase = "true";
   installPhase = ''
