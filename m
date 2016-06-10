From: "Tom Dimiduk" <tom@dimiduk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emcee: init at 2.1
Date: Fri, 10 Jun 2016 18:33:34 +0000
Message-ID: <16128.patch.2c07e37ae597@nixpkgs.nixlore.dev>
In-Reply-To: <16128@nixpkgs.nixlore.dev>
References: <16128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16128/commits/2c07e37ae597a2dbc719434b1bc06edf14d6178c
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2757bae982b7..41f93cbc5e8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -183,7 +183,19 @@ in modules // {
     };
   };
 
-
+  emcee = buildPythonPackage {
+    name = "emcee-2.1.0";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/de/00/2358f12c98fa74ab58d78e6a4a4f9a8152fadf6ade2d809d98d771dcc31b/emcee-2.1.0.tar.gz";
+      md5 = "c6b6fad05c824d40671d4a4fc58dfff7";
+    };
+    propagatedBuildInputs = [ self.numpy ];
+    meta = {
+      homepage = "http://dan.iel.fm/emcee";
+      license = "MIT";
+      description = "Kick ass affine-invariant ensemble MCMC sampling";
+    };
+  };
 
   dbus = callPackage ../development/python-modules/dbus {
     dbus = pkgs.dbus;
