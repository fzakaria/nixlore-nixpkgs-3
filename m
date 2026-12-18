From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caelestia-cli: use upstream distribution name as pname
Date: Fri, 18 Dec 2026 16:04:34 +0000
Message-ID: <604270.patch.2a69facd954a@nixpkgs.nixlore.dev>
In-Reply-To: <604270@nixpkgs.nixlore.dev>
References: <604270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604270/commits/2a69facd954a0c11690086be04be2d081b70b1a1
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's pyproject.toml names the Python distribution `caelestia`, while the repository and Nixpkgs attribute are named `caelestia-cli`. Using the Python distribution name as pname makes pythonMetadataCheckPhase pass when the package is used via toPythonModule.
---
 pkgs/by-name/ca/caelestia-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
index f2856c0a08e1..81f434abed48 100644
--- a/pkgs/by-name/ca/caelestia-cli/package.nix
+++ b/pkgs/by-name/ca/caelestia-cli/package.nix
@@ -18,7 +18,9 @@
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "caelestia-cli";
+  # Upstream's pyproject.toml names the Python distribution `caelestia`, while
+  # the repository and Nixpkgs attribute are named `caelestia-cli`.
+  pname = "caelestia";
   version = "1.1.4";
 
   src = fetchFromGitHub {
