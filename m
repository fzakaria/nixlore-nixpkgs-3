From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.pot: fix build on darwin
Date: Tue, 09 Apr 2019 13:34:37 +0000
Message-ID: <59211.patch.64a0e6fe03fb@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211/commits/64a0e6fe03fb13afcf733b4b601d138067ecd1e8
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0cdff58b3f6e4a8c4e967748253a8bb3bae3c291)
---
 pkgs/development/python-modules/pot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
index f017ff5fb54f..2cc9e3368c76 100644
--- a/pkgs/development/python-modules/pot/default.nix
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -61,6 +61,9 @@ buildPythonPackage rec {
       --replace " --junit-xml=junit-results.xml" ""
     substituteInPlace setup.py \
       --replace '"oldest-supported-numpy", ' ""
+
+    # we don't need setup.py to find the macos sdk for us
+    sed -i '/sdk_path/d' setup.py
   '';
 
   # To prevent importing of an incomplete package from the build directory
