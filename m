From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add platforms attribute to umockdev
Date: Fri, 09 Mar 2018 23:48:43 +0000
Message-ID: <36709.patch.514accad2eb3@nixpkgs.nixlore.dev>
In-Reply-To: <36709@nixpkgs.nixlore.dev>
References: <36709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36709/commits/514accad2eb3e79f736f2605dc53dc4fdcc8a6d6
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #36707 to observe that the build fails. It depends on linux specific packages such as systemd.
---
 pkgs/development/libraries/umockdev/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
index a0936310c42f..ccf5652b315c 100644
--- a/pkgs/development/libraries/umockdev/default.nix
+++ b/pkgs/development/libraries/umockdev/default.nix
@@ -21,5 +21,6 @@ stdenv.mkDerivation rec {
     description = "Mock hardware devices for creating unit tests";
     license = licenses.lgpl2;
     maintainers = [ maintainers.ndowens ];
+    platforms = with platforms; linux;
   };
 }
