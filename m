From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpsoffice-cn(linux): fix build
Date: Sat, 19 Dec 2026 02:40:13 +0000
Message-ID: <604490.patch.ad2c1b339ce1@nixpkgs.nixlore.dev>
In-Reply-To: <604490@nixpkgs.nixlore.dev>
References: <604490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604490/commits/ad2c1b339ce10a7f5fe71750cd008711d9c76f3a
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice-cn/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
index 2bbaf0c9733f..5448a6b5f024 100644
--- a/pkgs/by-name/wp/wpsoffice-cn/package.nix
+++ b/pkgs/by-name/wp/wpsoffice-cn/package.nix
@@ -189,11 +189,14 @@ else
           --replace-fail /opt/kingsoft/wps-office $out/opt/kingsoft/wps-office
       done
 
-      for i in $out/share/applications/*; do
-        substituteInPlace $i \
+      for i in et wps wpp pdf prometheus; do
+        substituteInPlace $out/share/applications/wps-office-"$i".desktop \
           --replace-fail /usr/bin/ ""
       done
 
+      substituteInPlace $out/share/applications/wps-office-diagnostictool.desktop \
+        --replace-fail /opt/kingsoft/wps-office $out/opt/kingsoft/wps-office
+
       runHook postInstall
     '';
 
