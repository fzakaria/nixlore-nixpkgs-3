From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.python-dbusmock: propagated dbus-python as dependency
Date: Tue, 03 Mar 2020 19:22:25 +0000
Message-ID: <81645.patch.9c7d08d90c8f@nixpkgs.nixlore.dev>
In-Reply-To: <81645@nixpkgs.nixlore.dev>
References: <81645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81645/commits/9c7d08d90c8f7713951fbf6750160613c0b139d6
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python module `dbus` is required to use this package. It should be
propagated.
---
 pkgs/development/python-modules/python-dbusmock/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index 9cfc68dee465..1efd42a70eb8 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage rec {
     pygobject3 bluez bluez.test networkmanager
   ];
 
+  propagatedBuildInputs = [ dbus-python ];
+
   checkPhase = ''
     runHook preCheck
     export PATH="$PATH:${bluez.test}/test";
