From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Disable percol for python3.
Date: Thu, 25 Dec 2014 11:31:51 +0000
Message-ID: <5467.patch.c9270479c35d@nixpkgs.nixlore.dev>
In-Reply-To: <5467@nixpkgs.nixlore.dev>
References: <5467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5467/commits/c9270479c35dd97096b12dbfeddfb765994a20e3
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fec3d004842..79948de8709d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6636,6 +6636,7 @@ let
   percol = buildPythonPackage rec {
     name = "percol-${version}";
     version = "0.0.7";
+    disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/p/percol/${name}.tar.gz";
