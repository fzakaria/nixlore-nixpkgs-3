From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: allow setting metadata to check
Date: Thu, 31 Dec 2026 14:40:41 +0000
Message-ID: <609849.patch.abb0985dd8c9@nixpkgs.nixlore.dev>
In-Reply-To: <609849@nixpkgs.nixlore.dev>
References: <609849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609849/commits/abb0985dd8c91bc0369fa0e8d518992781f4fd86
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, building a Python package will run pythonMetadataCheckPhase,
which validates that the name and version in the Python package metadata
matches that in the derivation metadata.  Normally that's fine,
occasionally that's incorrect.

Rather than the current position of needing to either have the metadata
all match or to disable the test entirely, allow overriding specific
values that the test checks for, and only use the pname and version from
the derivation definition if there is no explicit value to test against.
---
 .../interpreters/python/hooks/python-metadata-check-hook.sh   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
index a328f319b00c..112c8240c271 100644
--- a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
@@ -13,9 +13,9 @@ pythonMetadataCheckPhase() {
     pythonMetadataCheckOutput=$python
   fi
   # shellcheck disable=SC2154
-  local derivationPname="$pname"
+  local derivationPname="${pythonMetadataCheckName:-"$pname"}"
   # shellcheck disable=SC2154
-  local derivationVersion="$version"
+  local derivationVersion="${pythonMetadataCheckVersion:-"$version"}"
   # `python -P` avoids picking up egg-info dirs in $PWD
   local metadataVersion
   metadataVersion="$(PYTHONPATH="$pythonMetadataCheckOutput/@pythonSitePackages@:$PYTHONPATH" \
