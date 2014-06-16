From: "third3ye" <tredje0ye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Icon is not showing in menus
Date: Mon, 16 Jun 2014 02:44:17 +0000
Message-ID: <2958.patch.656d540688de@nixpkgs.nixlore.dev>
In-Reply-To: <2958@nixpkgs.nixlore.dev>
References: <2958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2958/commits/656d540688dea4f9ff7a63c75462a3488ddacee9
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by the fact that the thunderbird library folder is not called 'thunderbird-17.0.11esr', but 'thunderbird-17.0.11'. I've implemented a "hackish" solution (without using sed, awk or cut - because I'm a complete newb) where there is a "friendlyVersion" variable that is simply a carbon copy of the version variable, minus the three last characters.
---
 .../networking/mailreaders/thunderbird/default.nix             | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
index 3a8dab10ff28..d630de7a998b 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
@@ -13,6 +13,7 @@
 }:
 
 let version = "17.0.11esr"; in
+let friendlyVersion = "17.0.11"; in
 
 stdenv.mkDerivation {
   name = "thunderbird-${version}";
@@ -75,7 +76,7 @@ stdenv.mkDerivation {
       [Desktop Entry]
       Type=Application
       Exec=$out/bin/thunderbird
-      Icon=$out/lib/thunderbird-${version}/chrome/icons/default/default256.png
+      Icon=$out/lib/thunderbird-${friendlyVersion}/chrome/icons/default/default256.png
       Name=Thunderbird
       GenericName=Mail Reader
       Categories=Application;Network;
