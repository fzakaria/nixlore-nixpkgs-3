From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] gmusicapi: fix dependency to gpsoauth
Date: Fri, 11 Mar 2016 12:07:24 +0000
Message-ID: <13835.patch.614af92b0e71@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/614af92b0e719ff48047293f46b2d67fbe31626a
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a newer version of gmusicapi depending on a newer version of
gpsoauth but I had problems building it. I leave updating gmusicapi as
an exercise to the maintainer.
---
 pkgs/top-level/python-packages.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 494ecb3ed2cd..a02687ff562a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5646,6 +5646,18 @@ in modules // {
       sha256 = "1zji4cgylyzz97cz69lywkbsn5nvvzrhk7iaqnpqpfvj9gwdchwn";
     };
 
+    disabled = isPy3k;
+
+    gpsoauth-old = buildPythonPackage rec {
+      version = "0.0.4";
+      name = "gpsoauth-${version}";
+      src = pkgs.fetchurl {
+        url = "https://pypi.python.org/packages/source/g/gpsoauth/${name}.tar.gz";
+        sha256 = "1mhd2lkl1f4fmia1cwxwik8gvqr5q16scjip7kfwzadh9a11n9kw";
+      };
+      propagatedBuildInputs = with self; [cffi cryptography enum34 idna ipaddress ndg-httpsclient pyopenssl pyasn1 pycparser pycrypto requests2 six];
+    };
+
     propagatedBuildInputs = with self; [
       validictory
       decorator
@@ -5659,9 +5671,8 @@ in modules // {
       appdirs
       oauth2client
       pyopenssl
-      gpsoauth
       MechanicalSoup
-    ];
+    ] ++ [ gpsoauth-old ];
 
     meta = {
       description = "An unofficial API for Google Play Music";
