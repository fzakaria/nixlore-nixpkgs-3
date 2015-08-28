From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidgin-opensteamworks: 1.5.1 -> 1.6.1
Date: Fri, 28 Aug 2015 11:43:31 +0000
Message-ID: <9489.patch.05b46609531b@nixpkgs.nixlore.dev>
In-Reply-To: <9489@nixpkgs.nixlore.dev>
References: <9489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9489/commits/05b46609531bca49eae23e71c756f41ef77e4ff0
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, changed source url to (new) official github repo
---
 .../pidgin-plugins/pidgin-opensteamworks/default.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks/default.nix
index 30d90ba302d4..e03b61b61824 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, pidgin, unzip, glib, json_glib, nss, nspr, libgnome_keyring } :
 
 stdenv.mkDerivation rec {
-  name = "pidgin-opensteamworks-1.5.1";
+  name = "pidgin-opensteamworks-${version}";
+  version = "1.6.1";
 
-  # Temporarily sourcing this from a mirror in my github account, until such time as the project is officially migrated away from the deprecated google code service
   src = fetchFromGitHub {
-    owner = "Shados";
+    owner = "EionRobb";
     repo = "pidgin-opensteamworks";
-    rev = "4f0ea110a5bdba9d2b18ec8785b2edb276f0cccd";
-    sha256 = "0gcrc1yaf29yjfhpflpn451i7isw8zc7maw77g604815myc5k025";
+    rev = "${version}";
+    sha256 = "6ab27831e454ad3b440e4f06b52e0b3671a4f8417ba4da3ab6f56c56d82cc29b";
   };
 
   preConfigure = "cd steam-mobile";
