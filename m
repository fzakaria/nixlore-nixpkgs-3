From: "Ronny Pfannschmidt" <opensource@ronnypfannschmidt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python: simplify fetchPypiMirror as suggested
Date: Sun, 29 Jan 2017 11:31:47 +0000
Message-ID: <22257.patch.0516fd21bc78@nixpkgs.nixlore.dev>
In-Reply-To: <22257@nixpkgs.nixlore.dev>
References: <22257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22257/commits/0516fd21bc7831d372750e7e724201879a232777
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39b01c5d6a8f..5fdfeec94417 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -37,9 +37,9 @@ let
 
   graphiteVersion = "0.9.15";
 
-  fetchPypiMirror = ({ name ? null , pname ? null, version ? null, kind, ext, sha256}:
+  fetchPypiMirror = ({ kind, ext, sha256, ...} @ args:
     let
-      _name = if name == null then "${pname}-${version}" else name;
+      _name = args.name or "${args.pname}-${args.version}";
       _pdrv = builtins.parseDrvName _name;
     in
       pkgs.fetchurl {
