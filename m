From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wrappers: set gid for write
Date: Mon, 21 Dec 2026 09:32:06 +0000
Message-ID: <605404.patch.f922f7153485@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/f922f7153485b318c7fc606e7042792667ab1279
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 7d1c24674d09..d97f251dfbf9 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -282,8 +282,15 @@ in
           group = "root";
           inherit source;
         };
+        mkSetgidTty = source: {
+          setgid = true;
+          owner = "root";
+          group = "tty";
+          inherit source;
+        };
       in
       {
+        write = mkSetgidTty "${lib.getBin pkgs.util-linux}/bin/write";
         # These are mount related wrappers that require the +s permission.
         mount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/mount";
         umount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/umount";
