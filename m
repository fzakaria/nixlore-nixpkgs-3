From: "skykanin" <3789764+skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add mimeType to discord package
Date: Thu, 19 Dec 2019 19:25:33 +0000
Message-ID: <76057.patch.5c88c2d709de@nixpkgs.nixlore.dev>
In-Reply-To: <76057@nixpkgs.nixlore.dev>
References: <76057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76057/commits/5c88c2d709dee313b5b51e2104016f5cbe283c47
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/discord/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
index 4dadcb6ce232..4225e037e7fa 100644
--- a/pkgs/applications/networking/instant-messengers/discord/base.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/base.nix
@@ -48,6 +48,7 @@ in stdenv.mkDerivation rec {
     inherit desktopName;
     genericName = meta.description;
     categories = "Network;InstantMessaging;";
+    mimeType="x-scheme-handler/discord";
   };
 
   meta = with stdenv.lib; {
