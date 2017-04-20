From: "Luke Gorrie" <luke@snabb.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Fix shell quoting bug
Date: Thu, 20 Apr 2017 12:47:02 +0000
Message-ID: <25058.patch.5182eb7eed2c@nixpkgs.nixlore.dev>
In-Reply-To: <25058@nixpkgs.nixlore.dev>
References: <25058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25058/commits/5182eb7eed2cefc0c9fb4624bb26af5b74dea7e2
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/images/build-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/pharo/images/build-image.nix b/pkgs/development/pharo/images/build-image.nix
index 8fde01890478..d56db9c5482f 100644
--- a/pkgs/development/pharo/images/build-image.nix
+++ b/pkgs/development/pharo/images/build-image.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     trap cleanup EXIT
     cp $out/share/pharo-image/* \$tempdir
     chmod u+w \$tempdir/*.changes
-    exec ${pharo-vm}/bin/pharo-vm \$tempdir/*.image "$@"
+    exec ${pharo-vm}/bin/pharo-vm \$tempdir/*.image "\$@"
     EOF
   '';
 
