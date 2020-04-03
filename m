From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quaternion: 0.0.9.4c -> 0.0.9.4e
Date: Fri, 03 Apr 2020 07:25:06 +0000
Message-ID: <84167.patch.f4aa3c849ee2@nixpkgs.nixlore.dev>
In-Reply-To: <84167@nixpkgs.nixlore.dev>
References: <84167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84167/commits/f4aa3c849ee27a96da91233d09d01749abecad7e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/quaternion/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/quaternion/default.nix b/pkgs/applications/networking/instant-messengers/quaternion/default.nix
index ec6a497bde92..957b00809c55 100644
--- a/pkgs/applications/networking/instant-messengers/quaternion/default.nix
+++ b/pkgs/applications/networking/instant-messengers/quaternion/default.nix
@@ -25,7 +25,7 @@ let
       mv $out/bin/quaternion.app $out/Applications
       rmdir $out/bin || :
     '' else ''
-      substituteInPlace $out/share/applications/quaternion.desktop \
+      substituteInPlace $out/share/applications/com.github.quaternion.desktop \
         --replace 'Exec=quaternion' "Exec=$out/bin/quaternion"
     '';
 
@@ -40,7 +40,7 @@ let
   };
 
 in rec {
-  quaternion     = generic "0.0.9.4c"     "12mkwiqqbi4774kwl7gha72jyf0jf547acy6rw8ry249zl4lja54" "" libqmatrixclient_0_5;
+  quaternion     = generic "0.0.9.4e"     "0hqhg7l6wpkdbzrdjvrbqymmahziri07ba0hvbii7dd2p0h248fv" "" libqmatrixclient_0_5;
 
   quaternion-git = quaternion;
 }
