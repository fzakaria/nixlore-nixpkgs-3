From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] writeTextFile: add meta.binPath
Date: Sat, 24 Aug 2019 14:40:18 +0000
Message-ID: <67392.patch.e4c68d9a609f@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392/commits/e4c68d9a609f77193302116538549797b6e97a6a
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support the lib.binPath interface

    nix-repl> pkgs = import ./. {}
    nix-repl> pkg = pkgs.writeScript "foo" "hohoho"
    nix-repl> pkgs.lib.pkgBin pkg
    "/nix/store/v9xjci3rz9ck1amyfndh6wjz2f4d5v1l-foo"
    nix-repl> pkg2 = pkgs.writeScriptBin "foo" "hahaha"
    nix-repl> pkgs.lib.pkgBin pkg2
    "/nix/store/0zp2hj619874rh2g1v8n62958f6scp6f-foo/bin/foo"
---
 pkgs/build-support/trivial-builders.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 5210b7d7ba20..8e393dbb0d60 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -84,6 +84,9 @@ rec {
         # Pointless to do this on a remote machine.
         preferLocalBuild = true;
         allowSubstitutes = false;
+        meta = {
+          binPath = destination;
+        };
       }
       ''
         n=$out${destination}
