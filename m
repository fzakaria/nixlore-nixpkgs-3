From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] knowsmore: patch version
Date: Fri, 28 Aug 2026 20:55:04 +0000
Message-ID: <557507.patch.bae3d9aa9cde@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/bae3d9aa9cdee8a4bb5d1c7d886a464cbbe6a4bd
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205504.MvhOdaGRjhC6GsRRsjv4Br55HeodL27KShPrNOnMMe4@z>

---
 pkgs/by-name/kn/knowsmore/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/kn/knowsmore/package.nix b/pkgs/by-name/kn/knowsmore/package.nix
index 6b08c16dc3bb..d0c5647a6e38 100644
--- a/pkgs/by-name/kn/knowsmore/package.nix
+++ b/pkgs/by-name/kn/knowsmore/package.nix
@@ -16,6 +16,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-duNYODXWYAXAx6zjhtmiHNdImipJsGoalpfVpnuAzq4=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version=meta["__version__"],' 'version="${finalAttrs.version}",'
+  '';
+
   pythonRelaxDeps = [
     "neo4j"
     "urllib3"
