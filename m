From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.serversyncstorage: mark as broken if cornice.version != 0.17
Date: Fri, 19 Apr 2019 11:36:44 +0000
Message-ID: <59884.patch.dbc51f436d0a@nixpkgs.nixlore.dev>
In-Reply-To: <59884@nixpkgs.nixlore.dev>
References: <59884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59884/commits/dbc51f436d0a48e2af21557e3b8e4c76cdf56172
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package doesn't build if accessed directly from the top level
without a specially overridden cornice package supplied - as done
by syncserver
---
 pkgs/development/python-modules/serversyncstorage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
index 7342a729e292..2f7acce976de 100644
--- a/pkgs/development/python-modules/serversyncstorage/default.nix
+++ b/pkgs/development/python-modules/serversyncstorage/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
   ];
 
   meta = with stdenv.lib; {
+    broken = cornice.version != "0.17";
     description = "The SyncServer server software, as used by Firefox Sync";
     homepage = https://github.com/mozilla-services/server-syncstorage;
     license = licenses.mpl20;
