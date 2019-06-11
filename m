From: "caadar" <v88m@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Load completions on demand only.
Date: Tue, 11 Jun 2019 16:53:00 +0000
Message-ID: <62986.patch.9406779499a5@nixpkgs.nixlore.dev>
In-Reply-To: <62986@nixpkgs.nixlore.dev>
References: <62986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62986/commits/9406779499a53b3af2931bd799e1a8bfda73b52a
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 60a95128f3a4..aadf787cc52e 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -132,7 +132,7 @@ let
         rm -rf $out/share/zfs/zfs-tests
 
         # Add Bash completions.
-        install -v -m444 -D contrib/bash_completion.d/zfs $out/etc/bash_completion.d/zfs
+        install -v -m444 -D -t $out/share/bash-completion/completions contrib/bash_completion.d
       '';
 
       outputs = [ "out" ] ++ optionals buildUser [ "lib" "dev" ];
