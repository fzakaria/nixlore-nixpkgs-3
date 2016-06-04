From: "Azul" <mail@azulinho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pygit2: add six as a runtime dependency
Date: Sat, 04 Jun 2016 22:11:32 +0000
Message-ID: <15986.patch.c3ff0cd322ad@nixpkgs.nixlore.dev>
In-Reply-To: <15986@nixpkgs.nixlore.dev>
References: <15986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15986/commits/c3ff0cd322ad328f63951ac37ce8e1c252dab8a5
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressing @FRidh review on https://github.com/NixOS/nixpkgs/pull/15986#issuecomment-223798872

six is not listed in setup.py for pygit2, but it is listed as an instalation requirement.
https://github.com/libgit2/pygit2/blob/51915ddf0e319929653c7fc255f1536f4712928f/docs/install.rst
---
 pkgs/top-level/python-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da2320982913..682d5f774255 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16969,8 +16969,7 @@ in modules // {
       export DYLD_LIBRARY_PATH="${pkgs.libgit2}/lib"
     '' else "" );
 
-    buildInputs = with self; [ six ];
-    propagatedBuildInputs = with self; [ pkgs.libgit2 ] ++ optionals (!isPyPy) [ cffi ];
+    propagatedBuildInputs = with self; [ pkgs.libgit2 six ] ++ optionals (!isPyPy) [ cffi ];
 
     preCheck = ''
       # disable tests that require networking
