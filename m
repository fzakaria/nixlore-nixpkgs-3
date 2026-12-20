From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.deepsearch-toolkit: fix build
Date: Sun, 20 Dec 2026 18:31:33 +0000
Message-ID: <605155.patch.58c47aa6f4a0@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/58c47aa6f4a0e05a48c4414ea546e5244b1f7d85
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220183133.VVc-t0wMsnpxGL1dtWGzBITjnGsoBnyL-Jo9ntBDs9Y@z>

Fixed:

Checking runtime dependencies for deepsearch_toolkit-2.0.1-py3-none-any.whl
  - python-dateutil<3.0.0,>=2.8.2 not satisfied by version 4.0.0
---
 pkgs/development/python-modules/deepsearch-toolkit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/deepsearch-toolkit/default.nix b/pkgs/development/python-modules/deepsearch-toolkit/default.nix
index 9cafe886b389..79d5bc471dbd 100644
--- a/pkgs/development/python-modules/deepsearch-toolkit/default.nix
+++ b/pkgs/development/python-modules/deepsearch-toolkit/default.nix
@@ -61,6 +61,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "certifi"
+    "python-dateutil"
     "urllib3"
   ];
 
