From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] made renoise full version work. all done.
Date: Fri, 12 Jun 2015 13:14:32 +0000
Message-ID: <8309.patch.f451b3cf3897@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/f451b3cf3897d78dbd5618d70fb32133527d2d1e
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/renoise/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
index 654151e9767f..9a84feb13f75 100644
--- a/pkgs/applications/audio/renoise/default.nix
+++ b/pkgs/applications/audio/renoise/default.nix
@@ -29,7 +29,7 @@ let
       '';
 
       installPhase = ''
-        cd ${if demo then "Renoise_3_0_1_Demo_x86_64" else "Renoise_3_0_1_x86_64"}
+        cd ${if demo then "Renoise_3_0_1_Demo_x86_64" else "rns_3_0_1_linux_x86_64"}
 
         mkdir -p $out/
         cp -r ./Resources/* $out/
