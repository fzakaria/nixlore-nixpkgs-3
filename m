From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searx: disable check phase
Date: Thu, 21 Dec 2017 11:17:32 +0000
Message-ID: <32933.patch.e20eb667de9d@nixpkgs.nixlore.dev>
In-Reply-To: <32933@nixpkgs.nixlore.dev>
References: <32933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32933/commits/e20eb667de9d7122022baa4e20df6e868619e26b
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests need at least one python packages `splinter` that does not
yet exist in nixpkgs

Related #32244
---
 pkgs/servers/web-apps/searx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
index 1c5f52d4938e..9f0be6f18a8f 100644
--- a/pkgs/servers/web-apps/searx/default.nix
+++ b/pkgs/servers/web-apps/searx/default.nix
@@ -29,6 +29,8 @@ pythonPackages.buildPythonApplication rec {
     pyasn1 pyasn1-modules ndg-httpsclient certifi pysocks
   ];
 
+  doCheck = false;
+
   meta = with lib; {
     homepage = https://github.com/asciimoo/searx;
     description = "A privacy-respecting, hackable metasearch engine";
