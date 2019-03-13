From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] solaar: Modernizes build
Date: Wed, 13 Mar 2019 16:59:25 +0000
Message-ID: <57592.patch.1cfdbe99402c@nixpkgs.nixlore.dev>
In-Reply-To: <57592@nixpkgs.nixlore.dev>
References: <57592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57592/commits/1cfdbe99402c33613d5d885b983557fe55e12a72
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops unused namePrefix, uses pname/version.
---
 pkgs/applications/misc/solaar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/solaar/default.nix b/pkgs/applications/misc/solaar/default.nix
index 5877ac768291..1928da18681f 100644
--- a/pkgs/applications/misc/solaar/default.nix
+++ b/pkgs/applications/misc/solaar/default.nix
@@ -1,8 +1,8 @@
 {fetchFromGitHub, stdenv, gtk3, pythonPackages, gobject-introspection}:
 pythonPackages.buildPythonApplication rec {
-  name = "solaar-unstable-${version}";
+  pname = "solaar-unstable";
   version = "2019-01-30";
-  namePrefix = "";
+
   src = fetchFromGitHub {
     owner = "pwr";
     repo = "Solaar";
