From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.msgraph-sdk: allow newer flit-core
Date: Sat, 12 Dec 2026 15:19:48 +0000
Message-ID: <601400.patch.c34fe9e2f80a@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/c34fe9e2f80ade5f51495b4dcf9c49a1498abc7b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151948.DiWrwAZYVyMCthlbYPYV1pgKtlNdvkBEEhgpq9Hm1ZE@z>

---
 pkgs/development/python-modules/msgraph-sdk/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/msgraph-sdk/default.nix b/pkgs/development/python-modules/msgraph-sdk/default.nix
index c9b5e10064f8..ea64418a54af 100644
--- a/pkgs/development/python-modules/msgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/msgraph-sdk/default.nix
@@ -26,6 +26,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-/J93qyIdGcYssIxi986FusUzUFHW+9kHrCzGKWfSaAM=";
   };
 
+  # https://github.com/microsoftgraph/msgraph-sdk-python/pull/1589
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core >=3.2,<4' flit_core
+  '';
+
   build-system = [ flit-core ];
 
   dependencies = [
