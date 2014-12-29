From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] openafs-client: fix evaluation
Date: Mon, 29 Dec 2014 00:26:55 +0000
Message-ID: <5496.patch.c2800248118b@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/c2800248118b5d29930e2d24501e9c6135eed9f9
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openafs-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/openafs-client/default.nix b/pkgs/servers/openafs-client/default.nix
index 1d9bd52d9120..b5568e6a2ca3 100644
--- a/pkgs/servers/openafs-client/default.nix
+++ b/pkgs/servers/openafs-client/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
 
     ./regen.sh
 
-    ${optionalString (kerberos != null) ''
+    ${stdenv.lib.optionalString (kerberos != null) ''
       export KRB5_CONFIG=${kerberos}/bin/krb5-config"
     ''}
 
