From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: fix remaining dead homepages
Date: Tue, 29 Dec 2026 04:37:55 +0000
Message-ID: <608802.patch.b35fa42a6059@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/b35fa42a60592247f443f732fed063dc9a8d7cb8
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 nixos/doc/manual/release-notes/rl-2211.section.md      | 2 +-
 pkgs/development/python-modules/colander/default.nix   | 2 +-
 pkgs/development/python-modules/repoze-who/default.nix | 2 +-
 pkgs/development/python-modules/supervisor/default.nix | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 4e7004dd0155..dc1b14b25049 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -519,7 +519,7 @@ In addition to numerous new and upgraded packages, this release includes the fol
 
 - [TAYGA](http://www.litech.org/tayga/), an out-of-kernel stateless NAT64 implementation. Available as [services.tayga](#opt-services.tayga.enable).
 
-- [tmate-ssh-server](https://github.com/tmate-io/tmate-ssh-server), server side part of [tmate](https://tmate.io/). Available as [services.tmate-ssh-server](#opt-services.tmate-ssh-server.enable).
+- [tmate-ssh-server](https://github.com/tmate-io/tmate-ssh-server), server side part of [tmate](https://github.com/tmate-io/tmate). Available as [services.tmate-ssh-server](#opt-services.tmate-ssh-server.enable).
 
 - [Uptime Kuma](https://uptime.kuma.pet/), a fancy self-hosted monitoring tool. Available as [services.uptime-kuma](#opt-services.uptime-kuma.enable).
 
diff --git a/pkgs/development/python-modules/colander/default.nix b/pkgs/development/python-modules/colander/default.nix
index 652400b0ff12..72e3d6ac0b87 100644
--- a/pkgs/development/python-modules/colander/default.nix
+++ b/pkgs/development/python-modules/colander/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   meta = {
     description = "Simple schema-based serialization and deserialization library";
     homepage = "https://github.com/Pylons/colander";
-    license = lib.licenses.free; # http://repoze.org/LICENSE.txt
+    license = lib.licenses.free; # https://github.com/Pylons/colander/blob/main/LICENSE.txt
     maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/repoze-who/default.nix b/pkgs/development/python-modules/repoze-who/default.nix
index 52c281b6d22d..6a92f8878521 100644
--- a/pkgs/development/python-modules/repoze-who/default.nix
+++ b/pkgs/development/python-modules/repoze-who/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "WSGI Authentication Middleware / API";
-    homepage = "http://www.repoze.org";
+    homepage = "https://github.com/repoze/repoze.who";
     changelog = "https://github.com/repoze/repoze.who/blob/${version}/CHANGES.rst";
     license = lib.licenses.bsd0;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/supervisor/default.nix b/pkgs/development/python-modules/supervisor/default.nix
index 2888c3e91171..c5461e898ac2 100644
--- a/pkgs/development/python-modules/supervisor/default.nix
+++ b/pkgs/development/python-modules/supervisor/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage {
     description = "System for controlling process state under UNIX";
     homepage = "https://supervisord.org/";
     changelog = "https://github.com/Supervisor/supervisor/blob/${version}/CHANGES.rst";
-    license = lib.licenses.free; # http://www.repoze.org/LICENSE.txt
+    license = lib.licenses.free; # https://github.com/Supervisor/supervisor/blob/main/LICENSES.txt
     maintainers = with lib.maintainers; [ zimbatm ];
   };
 }
