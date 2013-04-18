From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] VM: Do not mount tmpfs on /tmp to avoid running out of memory.
Date: Thu, 18 Apr 2013 17:05:16 +0000
Message-ID: <470.patch.5d62dd7c3672@nixpkgs.nixlore.dev>
In-Reply-To: <470@nixpkgs.nixlore.dev>
References: <470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470/commits/5d62dd7c367235ec10ab285a7312d48163d647f3
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 294a067d28a9..89bf669b8a3c 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -137,7 +137,8 @@ rec {
     mount -t cifs //10.0.2.4/store /fs/nix/store -o guest,sec=none,sec=ntlm
 
     mkdir -p /fs/tmp
-    mount -t tmpfs -o "mode=755" none /fs/tmp
+    # tmpfs may be faster, but there's a tendency to run out of RAM on 32b systems
+    # mount -t tmpfs -o "mode=755" none /fs/tmp
 
     echo "mounting host's temporary directory..."
     mkdir -p /fs/tmp/xchg
