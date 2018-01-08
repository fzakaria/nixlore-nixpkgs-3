From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add a description about the patch
Date: Mon, 08 Jan 2018 22:26:35 +0000
Message-ID: <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
In-Reply-To: <33630@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630/commits/900e9713c42a0760950e5657d1200ceceacd4c7e
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/librepcb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index d436559d14c1..f4418f535632 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ qtbase ];
 
+	# LibrePCB still supports QT below 5.9. But some code lines break the build, so they are removed by this patch so that the software builds.
   patches = [ ./fix-2017-12.patch ];
 
   qmakeFlags = ["-r"];
