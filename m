From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] netsurf: only wrap one time for GTK build
Date: Thu, 25 Jul 2019 01:26:14 +0000
Message-ID: <65360.patch.d53399e1b31d@nixpkgs.nixlore.dev>
In-Reply-To: <65360@nixpkgs.nixlore.dev>
References: <65360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65360/commits/d53399e1b31dc79a003e569d27900466a0b313c9
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/netsurf/browser/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/netsurf/browser/default.nix b/pkgs/applications/misc/netsurf/browser/default.nix
index e9178c3796e5..db39e97018af 100644
--- a/pkgs/applications/misc/netsurf/browser/default.nix
+++ b/pkgs/applications/misc/netsurf/browser/default.nix
@@ -86,10 +86,17 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin $out/share/Netsurf/${uilib}
     cmd=$(case "${uilib}" in framebuffer) echo nsfb;; gtk) echo nsgtk;; esac)
     cp $cmd $out/bin/netsurf
-    wrapProgram $out/bin/netsurf --set NETSURFRES $out/share/Netsurf/${uilib}/res
     tar -hcf - frontends/${uilib}/res | (cd $out/share/Netsurf/ && tar -xvpf -)
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set NETSURFRES $out/share/Netsurf/${uilib}/res
+    )
+  '' + stdenv.lib.optionalString (uilib != "gtk") ''
+    wrapProgram $out/bin/netsurf "''${gappsWrapperArgs[@]}"
+  '';
+
   meta = with stdenv.lib; {
     homepage = http://www.netsurf-browser.org/;
     description = "Free opensource web browser";
