From: "caadar" <v88m@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add Bash completions for ZFS.
Date: Tue, 11 Jun 2019 16:52:59 +0000
Message-ID: <62986.patch.14cf06431a2e@nixpkgs.nixlore.dev>
In-Reply-To: <62986@nixpkgs.nixlore.dev>
References: <62986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62986/commits/14cf06431a2ed60ab1d4834fce8e168004e1a3f6
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 5e20f112fee2..60a95128f3a4 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -130,6 +130,9 @@ let
 
         # Remove tests because they add a runtime dependency on gcc
         rm -rf $out/share/zfs/zfs-tests
+
+        # Add Bash completions.
+        install -v -m444 -D contrib/bash_completion.d/zfs $out/etc/bash_completion.d/zfs
       '';
 
       outputs = [ "out" ] ++ optionals buildUser [ "lib" "dev" ];
