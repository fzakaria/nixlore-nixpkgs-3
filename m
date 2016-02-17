From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fs: fix to make it work on Python3
Date: Wed, 17 Feb 2016 12:45:45 +0000
Message-ID: <13066.patch.94a644cd6970@nixpkgs.nixlore.dev>
In-Reply-To: <13066@nixpkgs.nixlore.dev>
References: <13066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13066/commits/94a644cd6970b71a4eba47db6ada3981ffe44919
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyfilesystem is supposed to work on Python3
https://github.com/PyFilesystem/pyfilesystem/issues/246
---
 pkgs/top-level/python-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42eac4716b2b..5edfe2f0c32d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8958,9 +8958,6 @@ in modules // {
       ${python.interpreter} -m unittest discover
     '';
 
-    # Judging from SyntaxError
-    disabled = isPy3k;
-
     # Lots of errors. Likely due to being in a chroot
     doCheck = false;
 
