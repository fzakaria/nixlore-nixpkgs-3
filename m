From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dex-oidc: add templates example
Date: Thu, 25 Apr 2019 22:03:14 +0000
Message-ID: <60234.patch.680d3d5ddcd8@nixpkgs.nixlore.dev>
In-Reply-To: <60234@nixpkgs.nixlore.dev>
References: <60234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60234/commits/680d3d5ddcd8f1e72b669d97c6e83a8524cb20e3
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dex/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/dex/default.nix b/pkgs/servers/dex/default.nix
index 639702fb90d7..1f9c2c9cb77f 100644
--- a/pkgs/servers/dex/default.nix
+++ b/pkgs/servers/dex/default.nix
@@ -21,6 +21,11 @@ buildGoPackage rec {
     "-ldflags=-w -X ${goPackagePath}/version.Version=${src.rev}"
   ];
 
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r go/src/${goPackagePath}/web $out/share/web
+  '';
+
   meta = {
     description = "OpenID Connect and OAuth2 identity provider with pluggable connectors";
     license = lib.licenses.asl20;
