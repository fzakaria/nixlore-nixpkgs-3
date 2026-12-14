From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] teamviewer: add teamvieweruri.desktop
Date: Mon, 14 Dec 2026 19:39:04 +0000
Message-ID: <602439.patch.2db9f1fd89a8@nixpkgs.nixlore.dev>
In-Reply-To: <602439@nixpkgs.nixlore.dev>
References: <602439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602439/commits/2db9f1fd89a87b1172431d372774a1a61f265618
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6b2d4062a5bad757244019da4cdb0f1114ef0a6)
---
 pkgs/by-name/te/teamviewer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 4588ea4aeaff..f92473d76234 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -140,6 +140,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     sed -i "s,/opt/teamviewer,$out/share/teamviewer,g" $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop
 
+    substituteInPlace "$out/share/teamviewer/tv_bin/desktop/teamvieweruri.desktop" \
+      --replace-fail '/opt/teamviewer/tv_bin/script/teamviewer --url "%u"' "$out/bin/teamviewer --url %u"
+    ln -s "$out/share/teamviewer/tv_bin/desktop/teamvieweruri.desktop" "$out/share/applications"
+
     substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_aux \
       --replace '/lib64/ld-linux-x86-64.so.2' '${glibc.out}/lib/ld-linux-x86-64.so.2'
     substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_config \
