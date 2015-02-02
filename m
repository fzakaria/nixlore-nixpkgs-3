From: "j-keck" <jhyphenkeck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libcap_progs: fix bash path
Date: Mon, 02 Feb 2015 21:10:03 +0000
Message-ID: <6109.patch.236f7fd20dc1@nixpkgs.nixlore.dev>
In-Reply-To: <6109@nixpkgs.nixlore.dev>
References: <6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6109/commits/236f7fd20dc1b0c05d94f43c4ef749928e1bee4a
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  * in progs/capsh.c is the bash path hardcoded to '/bin/bash'.
  * this fix set's the bash path from PATH.
---
 .../linux/libcap/progs-bash-path.patch            | 15 ---------------
 pkgs/os-specific/linux/libcap/progs.nix           |  5 ++++-
 2 files changed, 4 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/libcap/progs-bash-path.patch

diff --git a/pkgs/os-specific/linux/libcap/progs-bash-path.patch b/pkgs/os-specific/linux/libcap/progs-bash-path.patch
deleted file mode 100644
index 359d95400fa6..000000000000
--- a/pkgs/os-specific/linux/libcap/progs-bash-path.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-this patch set the bash path from '/bin/bash' to '/var/run/current-system/sw/bin/bash'
-
-diff --git a/progs/capsh.c b/progs/capsh.c
-index 52336d7..fd98a03 100644
---- a/progs/capsh.c
-+++ b/progs/capsh.c
-@@ -556,7 +556,7 @@ int main(int argc, char *argv[], char *envp[])
- 	    }
- 	    printf("\n");
- 	} else if ((!strcmp("--", argv[i])) || (!strcmp("==", argv[i]))) {
--	    argv[i] = strdup(argv[i][0] == '-' ? "/bin/bash" : argv[0]);
-+	    argv[i] = strdup(argv[i][0] == '-' ? "/var/run/current-system/sw/bin/bash" : argv[0]);
- 	    argv[argc] = NULL;
- 	    execve(argv[i], argv+i, envp);
- 	    fprintf(stderr, "execve /bin/bash failed!\n");
diff --git a/pkgs/os-specific/linux/libcap/progs.nix b/pkgs/os-specific/linux/libcap/progs.nix
index c287c4379586..9b2a8b69c3ca 100644
--- a/pkgs/os-specific/linux/libcap/progs.nix
+++ b/pkgs/os-specific/linux/libcap/progs.nix
@@ -9,7 +9,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libcap ];
 
-  patches = [ ./progs-bash-path.patch ];
+  prePatch = ''
+    BASH=$(type -tp bash)
+    substituteInPlace progs/capsh.c --replace "/bin/bash" "$BASH"
+  '';
 
   preConfigure = "cd progs";
 
