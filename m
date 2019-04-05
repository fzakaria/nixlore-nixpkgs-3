From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidgin: fix gst plugin path for audio/video
Date: Fri, 05 Apr 2019 10:13:37 +0000
Message-ID: <59003.patch.0dd9a8f658f8@nixpkgs.nixlore.dev>
In-Reply-To: <59003@nixpkgs.nixlore.dev>
References: <59003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59003/commits/0dd9a8f658f87e0c11e3406a7276967b5d2fda32
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/pidgin/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index 12348fe548c7..8b6863384b3f 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -62,7 +62,7 @@ let unwrapped = stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapProgram $out/bin/pidgin \
-      --prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
   '';
 
   meta = with stdenv.lib; {
