From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: fix https://hydra.nixos.org/build/116132269
Date: Sun, 05 Apr 2020 17:17:48 +0000
Message-ID: <84369.patch.f03c088a36e1@nixpkgs.nixlore.dev>
In-Reply-To: <84369@nixpkgs.nixlore.dev>
References: <84369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84369/commits/f03c088a36e1689e93b515256b17aedf5ac610c3
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index a032a3c12ad3..316b86efe613 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -1,6 +1,8 @@
-with import <nixpkgs> {};
-
-{ stdenv, lib, makeWrapper, fetchFromGitHub, fetchurl, fetchzip }:
+{ stdenv, lib, makeWrapper, socat, iptables, iproute, bridge-utils
+, conntrack-tools, buildGoPackage, git, runc, libseccomp, pkgconfig
+, autoPatchelfHook, breakpointHook, ethtool, utillinux, ipset
+, fetchFromGitHub, fetchurl, fetchzip, fetchgit
+}:
 
 with lib;
 
