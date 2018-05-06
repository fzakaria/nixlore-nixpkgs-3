From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] unix-tools: add some extra info
Date: Sun, 06 May 2018 20:42:07 +0000
Message-ID: <40047.patch.0998500a1a3c@nixpkgs.nixlore.dev>
In-Reply-To: <40047@nixpkgs.nixlore.dev>
References: <40047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40047/commits/0998500a1a3c1ccd8b1e6b7b9242e925819c35bf
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

specifically what should go in unix-tools.nix
---
 pkgs/top-level/unix-tools.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
index 26adcda8ee17..a26eab30d0f5 100644
--- a/pkgs/top-level/unix-tools.nix
+++ b/pkgs/top-level/unix-tools.nix
@@ -10,6 +10,14 @@
 # instance, if your program needs to use "ps", just list it as a build
 # input, not "procps" which requires Linux.
 
+# Utilities here should be listed in the POSIX standard. The
+# complete list is available at:
+# http://pubs.opengroup.org/onlinepubs/9699919799/utilities/contents.html
+
+# A few exceptions to the above rule exist including getent, mount,
+# umount, fdisk, fsck. These are included mainly because many UNIXy
+# operating systems include them by default and are widely used.
+
 let
 
   singleBinary = cmd: providers: let
