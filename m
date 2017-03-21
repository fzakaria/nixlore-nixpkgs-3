From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gmtp: fix native build inputs
Date: Tue, 21 Mar 2017 20:00:01 +0000
Message-ID: <24178.patch.4ab502ed5a4a@nixpkgs.nixlore.dev>
In-Reply-To: <24178@nixpkgs.nixlore.dev>
References: <24178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24178/commits/4ab502ed5a4a885d51946e4f3ca3895063fd3e45
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gmtp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gmtp/default.nix b/pkgs/applications/misc/gmtp/default.nix
index 334873ae9e3b..c2c2755fe8dd 100644
--- a/pkgs/applications/misc/gmtp/default.nix
+++ b/pkgs/applications/misc/gmtp/default.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation {
     sha256 = "b21b9a8e66ae7bb09fc70ac7e317a0e32aff3917371a7241dea73c41db1dd13b";
   };
 
-  buildInputs = [ pkgconfig libmtp libid3tag flac libvorbis gtk3
-                  gsettings_desktop_schemas wrapGAppsHook];
+  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
+  buildInputs = [ libmtp libid3tag flac libvorbis gtk3 gsettings_desktop_schemas ];
 
   enableParallelBuilding = true;
 
