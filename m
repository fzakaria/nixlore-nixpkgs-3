From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] fix derivation arguments
Date: Wed, 12 Jun 2019 02:04:47 +0000
Message-ID: <63007.patch.17c45f55a313@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/17c45f55a3132b8a11505a71daf178f2f45db8ce
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-testmon/default.nix | 3 ++-
 pkgs/development/python-modules/pytest-watch/default.nix   | 5 ++++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index 9bf9cf3d3c03..720c450e454a 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -3,7 +3,8 @@
 , pythonPackages
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
+, coverage
+, pytest
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index bf442ea38e18..7b16a32c8612 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -3,7 +3,10 @@
 , pythonPackages
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
+, docopt
+, colorama
+, pytest
+, watchdog
 }:
 
 buildPythonPackage rec {
