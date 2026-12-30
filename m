From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-plugins.matrix-synapse-shared-secret-auth: fix pname and version metadata
Date: Wed, 30 Dec 2026 05:02:51 +0000
Message-ID: <609284.patch.38f587db4053@nixpkgs.nixlore.dev>
In-Reply-To: <609284@nixpkgs.nixlore.dev>
References: <609284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609284/commits/38f587db405318bf1979de137dd07369cfa793df
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following issues:

* Upstream's distribution name is shared_secret_authenticator
* The 2.0.3 tag did not bump the version in setup.py

Ref: #608011

Assisted-By: Claude Code (Claude Opus 5.5)
Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 .../plugins/shared-secret-auth.nix                        | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/shared-secret-auth.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/shared-secret-auth.nix
index 6d40b5055f98..8c5c42c3bd2c 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/shared-secret-auth.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/shared-secret-auth.nix
@@ -7,7 +7,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "matrix-synapse-shared-secret-auth";
+  pname = "shared-secret-authenticator";
   version = "2.0.3";
   format = "setuptools";
 
@@ -18,6 +18,12 @@ buildPythonPackage rec {
     sha256 = "sha256-ZMEUBC2Y4J1+4tHfsMxqzTO/P1ef3aB81OAhEs+Tdc4=";
   };
 
+  # The 2.0.3 tag did not bump the version in setup.py.
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="2.0.2"' 'version="${version}"'
+  '';
+
   doCheck = false;
   pythonImportsCheck = [ "shared_secret_authenticator" ];
 
