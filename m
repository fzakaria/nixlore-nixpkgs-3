From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caelestia-cli: disable python metadata check
Date: Fri, 18 Dec 2026 16:04:34 +0000
Message-ID: <604270.patch.be3dfeb856ea@nixpkgs.nixlore.dev>
In-Reply-To: <604270@nixpkgs.nixlore.dev>
References: <604270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604270/commits/be3dfeb856ea9c90aad6b39c8900729bee2c101b
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218160434.b1c5n9uZg2Te6Q2nKBwV1--SdzWWoFFiBIJns2mx98c@z>

Upstream's pyproject.toml names the distribution `caelestia`, while the repository and package are named `caelestia-cli`. pythonMetadataCheckPhase resolves the distribution by pname and fails when the package is used via toPythonModule, so disable the check.
---
 pkgs/by-name/ca/caelestia-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
index f2856c0a08e1..0682fa361d4c 100644
--- a/pkgs/by-name/ca/caelestia-cli/package.nix
+++ b/pkgs/by-name/ca/caelestia-cli/package.nix
@@ -42,6 +42,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "caelestia" ];
 
+  # Upstream's pyproject.toml names the distribution `caelestia`, while the
+  # repository and Nixpkgs package are named `caelestia-cli`. The metadata check
+  # resolves the distribution by pname, so disable it for toPythonModule users.
+  dontCheckPythonMetadata = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
   runtimeDeps = [
