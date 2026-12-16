From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] teamviewer: add teamvieweruri.desktop
Date: Wed, 16 Dec 2026 10:23:11 +0000
Message-ID: <603136.patch.b3d60cf3b62f@nixpkgs.nixlore.dev>
In-Reply-To: <603136@nixpkgs.nixlore.dev>
References: <603136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603136/commits/b3d60cf3b62f62af0af78a3177cb543eb76f8e8d
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6b2d4062a5bad757244019da4cdb0f1114ef0a6)
---
 pkgs/by-name/te/teamviewer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 322df40348a1..0f48a42a7817 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -139,6 +139,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     sed -i "s,/opt/teamviewer,$out/share/teamviewer,g" $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop
 
+    substituteInPlace "$out/share/teamviewer/tv_bin/desktop/teamvieweruri.desktop" \
+      --replace-fail '/opt/teamviewer/tv_bin/script/teamviewer --url "%u"' "$out/bin/teamviewer --url %u"
+    ln -s "$out/share/teamviewer/tv_bin/desktop/teamvieweruri.desktop" "$out/share/applications"
+
     substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_aux \
       --replace '/lib64/ld-linux-x86-64.so.2' '${glibc.out}/lib/ld-linux-x86-64.so.2'
     substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_config \
