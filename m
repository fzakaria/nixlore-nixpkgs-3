From: "Christian Theune" <christian@theune.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: place mount.vboxsf in bin/ instead of sbin/
Date: Fri, 31 Jul 2015 06:41:47 +0000
Message-ID: <9063.patch.1fb1360ae250@nixpkgs.nixlore.dev>
In-Reply-To: <9063@nixpkgs.nixlore.dev>
References: <9063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9063/commits/1fb1360ae2508c1ffe9b858fb13be8548a40b429
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mount tools aren't looking in sbin/ any longer.
---
 .../virtualization/virtualbox/guest-additions/default.nix      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index b56e80eb3b67..ac447fd50d30 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -87,8 +87,9 @@ stdenv.mkDerivation {
     sed -i -e "s|/usr/bin|$out/bin|" bin/VBoxClient-all
 
     # Install binaries
+    mkdir -p $out/bin
+    install -m 4755 lib/VBoxGuestAdditions/mount.vboxsf $out/bin/mount.vboxsf
     mkdir -p $out/sbin
-    install -m 4755 lib/VBoxGuestAdditions/mount.vboxsf $out/sbin/mount.vboxsf
     install -m 755 sbin/VBoxService $out/sbin
 
     mkdir -p $out/bin
