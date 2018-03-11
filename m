From: "Badi Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.humanize: platforms = linux and darwin
Date: Sun, 11 Mar 2018 05:35:00 +0000
Message-ID: <36787.patch.95260be5bd96@nixpkgs.nixlore.dev>
In-Reply-To: <36787@nixpkgs.nixlore.dev>
References: <36787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36787/commits/95260be5bd96300109840e606214a47ced96aecf
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc ZHF #36454
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f829f25ee0a6..d3bda249ef2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4878,7 +4878,7 @@ in {
       homepage = https://github.com/jmoiron/humanize;
       license = licenses.mit;
       maintainers = with maintainers; [ matthiasbeyer ];
-      platforms = platforms.linux; # can only test on linux
+      platforms = with platforms; linux ++ darwin; # can only test on linux
     };
 
   };
