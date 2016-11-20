From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] Revert "linux-copperhead: 4.11.8.a -> 4.12.a"
Date: Sun, 20 Nov 2016 16:09:39 +0000
Message-ID: <20576.patch.cd1f998289aa@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576/commits/cd1f998289aaeea4b7008537c940f266ef53ce14
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cb703f1314987fe22a9a5fc3b468b7f311cc1ab7.
---
 .../linux/kernel/linux-hardened-copperhead.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix b/pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix
index fcd73823b89a..b779e8298c0a 100644
--- a/pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix
+++ b/pkgs/os-specific/linux/kernel/linux-hardened-copperhead.nix
@@ -1,15 +1,15 @@
 { stdenv, hostPlatform, fetchFromGitHub, perl, buildLinux, ... } @ args:
 
 let
-  version = "4.12";
+  version = "4.11.8";
   revision = "a";
-  sha256 = "1vh104y40b7lkmgdbr0rd56i6qydinijfnnzn5aj5fi4n0n750v6";
+  sha256 = "02wy5gpgl2hz06dlqcgg9i3ydnxkyw0m1350vc5xyh6ld5r7jnn5";
 in
 
 import ./generic.nix (args // {
   version = "${version}-${revision}";
-  extraMeta.branch = "4.12";
-  modDirVersion = "${version}.0";
+  extraMeta.branch = "4.11";
+  modDirVersion = version;
 
   src = fetchFromGitHub {
     inherit sha256;
