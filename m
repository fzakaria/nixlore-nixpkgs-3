From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] teamviewer: add teamvieweruri.desktop
Date: Mon, 14 Dec 2026 19:38:52 +0000
Message-ID: <602438.patch.3d919d7dc006@nixpkgs.nixlore.dev>
In-Reply-To: <602438@nixpkgs.nixlore.dev>
References: <602438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602438/commits/3d919d7dc006ff270a79ac48763a7bfd9e3fe250
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6b2d4062a5bad757244019da4cdb0f1114ef0a6)
---
 pkgs/by-name/te/teamviewer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index f5f7fc337b11..1a695777d2f0 100644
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
