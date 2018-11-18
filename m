From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cadence: limit to x64-linux
Date: Sun, 18 Nov 2018 16:39:08 +0000
Message-ID: <50610.patch.06b161363041@nixpkgs.nixlore.dev>
In-Reply-To: <50610@nixpkgs.nixlore.dev>
References: <50610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50610/commits/06b1613630412b7dd1f7ac6df5e96ea8acc7e3ee
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on aarch64 because the Makefile pass
"-msse -mfpmath=sse" flags (x86 only)
---
 pkgs/applications/audio/cadence/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/cadence/default.nix b/pkgs/applications/audio/cadence/default.nix
index 31123baeacae..c4e34ff7ce7d 100644
--- a/pkgs/applications/audio/cadence/default.nix
+++ b/pkgs/applications/audio/cadence/default.nix
@@ -76,6 +76,6 @@
     description = "Collection of tools useful for audio production";
     license = stdenv.lib.licenses.gpl2Plus;
     maintainers = with stdenv.lib.maintainers; [ genesis ];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
   };
 }
