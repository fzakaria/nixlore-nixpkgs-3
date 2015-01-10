From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] shotcut: mark as broken for now
Date: Sat, 10 Jan 2015 15:13:41 +0000
Message-ID: <5690.patch.9530bb21748d@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/9530bb21748d35f17232c2eea98a4a0bddac1719
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b65c8ffc3761b71a1278662faac265847d63687a)
---
 pkgs/applications/video/shotcut/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
index 79fd26204a90..484e28972cb2 100644
--- a/pkgs/applications/video/shotcut/default.nix
+++ b/pkgs/applications/video/shotcut/default.nix
@@ -34,5 +34,9 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = [ maintainers.goibhniu ];
     platforms = platforms.linux;
+
+    # after qt5 bump it probably needs to be updated,
+    # but newer versions seem to need newer than the latest stable mlt
+    broken = true;
   };
 }
