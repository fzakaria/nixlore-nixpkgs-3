From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.0.6
Date: Mon, 26 Feb 2018 11:50:42 +0000
Message-ID: <35602.c368476136@nixpkgs.nixlore.dev>
In-Reply-To: <35602@nixpkgs.nixlore.dev>
References: <35602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35602#issuecomment-368476136
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my own nixpkgs I am already using this (because it promises to fix big issues that take Consul down until restart, like [this one](https://github.com/hashicorp/consul/issues/3700)), and it's working fine.

It does break some things, espeially the strict enforcement of HTTP verbs (e.g. `PUT` vs `GET`); in particularly it breaks the version of the Python `consul` package that nix has packaged (`pythonPackages.consul`), for which an upstream [PR that fixes it](https://github.com/cablehead/python-consul/pull/182) has not been merged for 3 months without activity. I patched my nixpkgs to use the version in the PR.

We may want to do the same in nixpkgs, switching to the version in the PR until it's merged upstream.

Here's my commit:
```patch
commit e38b5292a3def39c044fffd33bac28792a3f13a8 (origin/nixos-17.09-benaco)
Author: Niklas Hambüchen <mail@nh2.me>
Date:   Wed Feb 14 18:45:34 2018 +0100

    consul: 0.9.3 -> 1.0.6; also upgrade python-consul to a PR that can handle Consul >= 1.0

diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
index d2ad5d0bd8..7230233908 100644
--- a/pkgs/servers/consul/default.nix
+++ b/pkgs/servers/consul/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "consul-${version}";
-  version = "0.9.3";
+  version = "1.0.6";
   rev = "v${version}";
 
   goPackagePath = "github.com/hashicorp/consul";
@@ -11,7 +11,7 @@ buildGoPackage rec {
     owner = "hashicorp";
     repo = "consul";
     inherit rev;
-    sha256 = "1176frp7kimpycsmz9wrbizf46jgxr8jq7hz5w4q1x90lswvrxv3";
+    sha256 = "06isx7y6nc3305d9bw61738jfmyyh0czshgfdn8dvhdhvxjs5pp2";
   };
 
   # Keep consul.ui for backward compatability
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4bf6d17f2c..0189ab7c6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3078,11 +3078,12 @@ in {
 
 
   consul = buildPythonPackage (rec {
-    name = "python-consul-0.7.0";
+    name = "python-consul-0.7.0-custom-consul-1.0";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/python-consul/${name}.tar.gz";
-      sha256 = "18gs5myk9wkkq5zvj0n0s68ngj3mrbdcifshxfj1j0bgb1km0wpm";
+    src = pkgs.fetchgit {
+      url = "https://github.com/matusvalo/python-consul.git";
+      rev = "6e30e947725fdf88afa0a0a58b7cd8d7d29485f5";
+      sha256 = "1ipazwafw418a6gclzayzzdhyjlkrscj4fjmvjrp04zpb4y4v1pr";
     };
 
     buildInputs = with self; [ requests six pytest ];
```
I didn't have to adjust the consul service in nixpkgs, that one worked out of the box (at least with the settings I use).

I haven't checked other languages' bindings in nixpkgs yet. I think it makes sense to ping the maintainers / people involved in other consul bindings and give them a week.

In general I'm very much in favour of doing this upgrade, but let's ping all involved binding users and give them a week to respond. I'll do that in a moment.
