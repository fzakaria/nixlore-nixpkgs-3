From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] osquery: use `stdenv.lib.nixpkgsVersion`
Date: Tue, 24 Apr 2018 18:37:04 +0000
Message-ID: <39416.patch.f66cdc71a330@nixpkgs.nixlore.dev>
In-Reply-To: <39416@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416/commits/f66cdc71a3300581501fd953f8e359b7ff824933
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way easier to understand and the officially recommended approach.

/cc @dezgeg @fpletz
---
 pkgs/tools/system/osquery/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
index 2a719efd79b3..b88186a610bf 100644
--- a/pkgs/tools/system/osquery/default.nix
+++ b/pkgs/tools/system/osquery/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   # this is what `osquery --help` will show as the version.
   OSQUERY_BUILD_VERSION = version;
-  OSQUERY_PLATFORM = "nixos;${builtins.readFile "${toString path}/.version"}";
+  OSQUERY_PLATFORM = "nixos;${stdenv.lib.nixpkgsVersion}";
 
   src = fetchFromGitHub {
     owner = "facebook";
