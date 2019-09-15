From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix build for lightgbm.
Date: Sun, 15 Sep 2019 18:30:57 +0000
Message-ID: <68858.patch.80959a424d38@nixpkgs.nixlore.dev>
In-Reply-To: <68858@nixpkgs.nixlore.dev>
References: <68858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68858/commits/80959a424d387f88b83d1e0f96788cf6be1ed5cd
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For zero hydra failures: #68361
---
 pkgs/development/python-modules/lightgbm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index 10dbcafd04bc..1b7d37938c08 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage rec {
     cmake
   ];
 
+  configurePhase = ''
+    export HOME=$(mktemp -d)
+    cmake compile
+  '';
+
   # we never actually explicitly call the install command so this is the only way
   # to inject these options to it - however, openmp-library doesn't appear to have
   # any effect, so we have to inject it into NIX_LDFLAGS manually below
