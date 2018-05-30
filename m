From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: allows to be less strict on modDirVersion
Date: Wed, 30 May 2018 15:44:09 +0000
Message-ID: <41262.patch.175849dab5b6@nixpkgs.nixlore.dev>
In-Reply-To: <41262@nixpkgs.nixlore.dev>
References: <41262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41262/commits/175849dab5b6b4eab8c76ac698667b0d2f0c8866
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos requires the nix package modDirVersion to match exactly the kernel
version, it might be best to leave some room for error (on minor version
for example).
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index fe46b9eab403..a9a08b08596a 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -170,8 +170,8 @@ let
         fi
         make modules_install $makeFlags "''${makeFlagsArray[@]}" \
           $installFlags "''${installFlagsArray[@]}"
-        unlink $out/lib/modules/${modDirVersion}/build
-        unlink $out/lib/modules/${modDirVersion}/source
+        unlink $out/lib/modules/$actualModDirVersion/build
+        unlink $out/lib/modules/$actualModDirVersion/source
 
         mkdir -p $dev/lib/modules/${modDirVersion}/build
         cp -dpR .. $dev/lib/modules/${modDirVersion}/source
