From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] VM: Pass sec=ntlm to mount.cifs, as sec=none no longer works with 3.8+ linux.
Date: Thu, 18 Apr 2013 17:05:18 +0000
Message-ID: <470.patch.b0183b44d158@nixpkgs.nixlore.dev>
In-Reply-To: <470@nixpkgs.nixlore.dev>
References: <470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470/commits/b0183b44d15872aaec7932150bffb34985321cf1
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 9f3b54233062..a8c690ba0e62 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -134,7 +134,7 @@ rec {
 
     echo "mounting Nix store..."
     mkdir -p /fs/nix/store
-    ${initrdUtils}/sbin/mount.cifs //10.0.2.4/store /fs/nix/store -o guest,sec=none
+    ${initrdUtils}/sbin/mount.cifs //10.0.2.4/store /fs/nix/store -o guest,sec=ntlm
 
     mkdir -p /fs/tmp
     # tmpfs may be faster, but there's a tendency to run out of RAM on 32b systems
@@ -142,7 +142,7 @@ rec {
 
     echo "mounting host's temporary directory..."
     mkdir -p /fs/tmp/xchg
-    ${initrdUtils}/sbin/mount.cifs //10.0.2.4/xchg /fs/tmp/xchg -o guest,sec=none
+    ${initrdUtils}/sbin/mount.cifs //10.0.2.4/xchg /fs/tmp/xchg -o guest,sec=ntlm
 
     mkdir -p /fs/proc
     mount -t proc none /fs/proc
