From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] enpass-mac: 6.11.20.2229 -> 6.12.7.2787
Date: Fri, 01 Jan 2027 09:52:43 +0000
Message-ID: <610097.patch.a694c16708e7@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/a694c16708e7dd6433033f0812942c5fcabdb62a
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2b01ca79071563ee43d3c9d1e138ebba0ea1765)
---
 pkgs/by-name/en/enpass-mac/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/enpass-mac/package.nix b/pkgs/by-name/en/enpass-mac/package.nix
index 34e3cfcdb9e9..47988562deb4 100644
--- a/pkgs/by-name/en/enpass-mac/package.nix
+++ b/pkgs/by-name/en/enpass-mac/package.nix
@@ -17,11 +17,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "enpass-mac";
-  version = "6.11.20.2229";
+  version = "6.12.7.2787";
 
   src = fetchurl {
     url = "https://dl.enpass.io/stable/mac/package/${finalAttrs.version}/Enpass.pkg";
-    hash = "sha256-o4IHDeuoOtZ6gvvfxrPFXCou0nkLOpcMnip/+f6eVkU=";
+    hash = "sha256-99U/7FgmK7aHSbKniktg8SXnL7pvX/Qzzo2iAOvq1A8=";
   };
 
   dontPatch = true;
@@ -64,8 +64,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       common-updater-scripts
     ];
     text = ''
+      userAgent="Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101 Firefox/140.0"
       url="https://www.enpass.io/download/macos/website/stable"
-      version=$(curl -Ls -o /dev/null -w "%{url_effective}" "$url" | awk -F'/' '{print $7}')
+      version=$(curl -Lsf --user-agent "$userAgent" -o /dev/null -w "%{url_effective}" "$url" | awk -F'/' '{print $7}')
       update-source-version enpass-mac "$version"
     '';
   });
