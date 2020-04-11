From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.pkgs.pymc3: unbreak
Date: Sat, 11 Apr 2020 20:13:05 +0000
Message-ID: <85027.patch.b7b33e2c5df1@nixpkgs.nixlore.dev>
In-Reply-To: <85027@nixpkgs.nixlore.dev>
References: <85027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85027/commits/b7b33e2c5df198dd46d47f8c673916c3a5307509
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The arviz and packaging dependencies are needed since the update to
pymc3 3.8.
---
 pkgs/development/python-modules/pymc3/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
index 922a8bb59c5a..0c99b501c3f2 100644
--- a/pkgs/development/python-modules/pymc3/default.nix
+++ b/pkgs/development/python-modules/pymc3/default.nix
@@ -9,6 +9,8 @@
 , tqdm
 , six
 , h5py
+, arviz
+, packaging
 , pytest
 , nose
 , parameterized
@@ -37,6 +39,8 @@ buildPythonPackage rec {
     tqdm
     six
     h5py
+    arviz
+    packaging
   ];
 
   checkInputs = [
