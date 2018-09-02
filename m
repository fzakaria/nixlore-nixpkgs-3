From: "Stephen" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/74] boost: disable python explicitly in b2Args (#45679)
Date: Sun, 02 Sep 2018 10:16:44 +0000
Message-ID: <45941.patch.775d1ecf578b@nixpkgs.nixlore.dev>
In-Reply-To: <45941@nixpkgs.nixlore.dev>
References: <45941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45941/commits/775d1ecf578bed07b22f5780feae60f6272b4f1e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b862a638952c814c49291ca3efa13e8363c77a2)
---
 pkgs/development/libraries/boost/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index dab6fac6f0cc..d2b70ebe6910 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -74,6 +74,7 @@ let
   ] ++ optional (link != "static") "runtime-link=${runtime-link}"
     ++ optional (variant == "release") "debug-symbols=off"
     ++ optional (toolset != null) "toolset=${toolset}"
+    ++ optional (!enablePython) "--without-python"
     ++ optional (mpi != null || hostPlatform != buildPlatform) "--user-config=user-config.jam"
     ++ optionals (hostPlatform.libc == "msvcrt") [
     "threadapi=win32"
