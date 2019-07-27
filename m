From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Mention issue upstream why preInstall is needed
Date: Sat, 27 Jul 2019 20:22:19 +0000
Message-ID: <65480.patch.6abe904b00b9@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/6abe904b00b9e7ea0fbcf650789046445225417d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index 662ab73f1a68..90a4af99ff9a 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -33,6 +33,7 @@ mkDerivation rec {
   # This is kind of ugly, but it works and it'll probably be quicker than to
   # bother the author of this program as he's using arch Linux and he'll probably be surprised that we
   # modify the prefix of our packages and not using `make DESTDIR= install`.
+  # See https://github.com/Martchus/syncthingtray/issues/42
   preInstall = ''
     echo grepping for ${qtbase.out} as \$qtbase in install files inside the build directory
     grep -l -R ${qtbase.out}/lib/qt- | while read f; do
