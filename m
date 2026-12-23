From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clouddrive2: 1.2.3 -> 1.2.5
Date: Wed, 23 Dec 2026 22:54:00 +0000
Message-ID: <606685.patch.a919257d3703@nixpkgs.nixlore.dev>
In-Reply-To: <606685@nixpkgs.nixlore.dev>
References: <606685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606685/commits/a919257d37037d2926a5ba9dc829d736646b10e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clouddrive2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clouddrive2/package.nix b/pkgs/by-name/cl/clouddrive2/package.nix
index aba1404e21a7..9a891b181db4 100644
--- a/pkgs/by-name/cl/clouddrive2/package.nix
+++ b/pkgs/by-name/cl/clouddrive2/package.nix
@@ -11,15 +11,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clouddrive2";
-  version = "1.2.3";
+  version = "1.2.5";
 
   src = fetchurl {
     url = "https://github.com/cloud-fs/cloud-fs.github.io/releases/download/v${finalAttrs.version}/clouddrive-2-${os}-${arch}-${finalAttrs.version}.tgz";
     hash =
       {
-        x86_64-linux = "sha256-ZYitrGaxbLqJuDkkN455TFv6LNR1/4bCY8y88FQOQ78=";
-        aarch64-linux = "sha256-P3ZD8+j5ECDn7Zp3KbFs90AiDVhg3r5GHYIFB/49yIQ=";
-        aarch64-darwin = "sha256-NGb4I3hkrJrsBhrnZSrGkgJikyUaf0fiLUVLEmhizE4=";
+        x86_64-linux = "sha256-A0XleIjXHKl56EbNOgz7MEVIv5y2c+0zTIuczilvraQ=";
+        aarch64-linux = "sha256-id/iaLFdSBmNsiMLenoUcHmckXGseSsDN9HAxGAgiU8=";
+        aarch64-darwin = "sha256-MOU24PTV4JI4xGpM9jc57KDlrSAzdfzzyswc5K+Y4ww=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
   };
