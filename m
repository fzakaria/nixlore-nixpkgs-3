From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] kernel: attempt to rerun unpackPhase if sthg fishy
Date: Fri, 10 Nov 2017 02:23:05 +0000
Message-ID: <31463.patch.e7018d383f17@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/e7018d383f17ecab977a5e92fd06b70297dcb7bc
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to compile/hack the kernel, it would keep asking me to
generate the .config file. That was because I had skipped the
unpackPhase. Also if one exit the nix-shell (voluntarely or because of
	an error) and wants to resume the configure phase, it would fail
because '$buildRoot' is not set; it is set during the unpackPhase.

My tackle on that is that there is a great chance the nix-shell was resumed from the unpacked folder.
Then the configurePhase sets the buildRoot accordingly.
I could have done it via a preConfigure hook but either way the current
situation is not good since one doesn"t know why he is asked to generate
the config. Dying with a message "set $buildRoot" could be an option.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index b4ee23079d93..983d553c8485 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -105,7 +105,16 @@ let
 
       configurePhase = ''
         runHook preConfigure
+        if [ -z "$buildRoot" ]; then
+
+          # assume we are in the $sourceRoot folder
+          echo "buildRoot is not set"
+          mkdir -p ../build
+          export buildRoot=$(pwd)/../build
+        fi
+
         ln -sv ${configfile} $buildRoot/.config
+        # ln -sv ${configfile} ''${buildRoot:=$(pwd)/../build}/.config
         make $makeFlags "''${makeFlagsArray[@]}" oldconfig
         runHook postConfigure
 
