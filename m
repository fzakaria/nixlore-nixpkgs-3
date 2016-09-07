From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] udiskie: use wrap GApps and icon setup hooks
Date: Wed, 07 Sep 2016 14:10:44 +0000
Message-ID: <18396.patch.1c5d42f7109a@nixpkgs.nixlore.dev>
In-Reply-To: <18396@nixpkgs.nixlore.dev>
References: <18396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18396/commits/1c5d42f7109ad6d6d9026abb23fb039c182cb866
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 350843e3df79..048dfb385fa4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27136,6 +27136,8 @@ in modules // {
 
     buildInputs = [
       pkgs.asciidoc-full        # For building man page.
+      pkgs.hicolor_icon_theme
+      pkgs.wrapGAppsHook
     ];
 
     propagatedBuildInputs = with self; [ pkgs.gobjectIntrospection pkgs.gtk3 pyyaml pygobject3 pkgs.libnotify pkgs.udisks2 pkgs.gettext self.docopt ];
@@ -27147,11 +27149,6 @@ in modules // {
       cp -v doc/udiskie.8 $out/share/man/man8/
     '';
 
-    preFixup = ''
-        wrapProgram "$out/bin/"* \
-          --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
-    '';
-
     # tests require dbusmock
     doCheck = false;
 
