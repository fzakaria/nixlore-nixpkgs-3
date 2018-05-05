From: "Matthew O'Gorman" <mog@rldn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: add git to chroot so it is usable by platformio command
Date: Sat, 05 May 2018 06:35:35 +0000
Message-ID: <39998.patch.b79d1e803154@nixpkgs.nixlore.dev>
In-Reply-To: <39998@nixpkgs.nixlore.dev>
References: <39998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39998/commits/b79d1e803154cc29debedb7ed4c1aa3de05e2af5
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/arduino/platformio/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/arduino/platformio/chrootenv.nix b/pkgs/development/arduino/platformio/chrootenv.nix
index f46e705fb901..ae68e84ab1c2 100644
--- a/pkgs/development/arduino/platformio/chrootenv.nix
+++ b/pkgs/development/arduino/platformio/chrootenv.nix
@@ -20,6 +20,7 @@ let
       };
     in (with pkgs; [
       zlib
+      git
     ]) ++ (with python.pkgs; [
       python
       setuptools
