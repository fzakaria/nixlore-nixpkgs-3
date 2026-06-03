From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] openvox: use default ruby
Date: Wed, 03 Jun 2026 06:03:45 +0000
Message-ID: <527421.patch.57a54e530c48@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/57a54e530c4860b3664618af9ad39e9495279011
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060345.90lsEqIH5o3id48mrFdVpcqHb8PcvvfWh0Q2nzOEpXQ@z>

---
 pkgs/by-name/lo/lolcat/package.nix  | 3 +--
 pkgs/by-name/op/openvox/package.nix | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/lolcat/package.nix b/pkgs/by-name/lo/lolcat/package.nix
index 8301ca611771..ed1306f3acee 100644
--- a/pkgs/by-name/lo/lolcat/package.nix
+++ b/pkgs/by-name/lo/lolcat/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
   bundlerApp,
-  ruby_3_4,
   bundlerUpdateScript,
 }:
 
-(bundlerApp.override { ruby = ruby_3_4; }) {
+bundlerApp {
   pname = "lolcat";
   gemdir = ./.;
   exes = [ "lolcat" ];
diff --git a/pkgs/by-name/op/openvox/package.nix b/pkgs/by-name/op/openvox/package.nix
index 503a54d8da7f..9f24521c31c2 100644
--- a/pkgs/by-name/op/openvox/package.nix
+++ b/pkgs/by-name/op/openvox/package.nix
@@ -3,11 +3,10 @@
   bundlerUpdateScript,
   lib,
   openvox,
-  ruby_3_4,
   testers,
 }:
 
-(bundlerApp.override { ruby = ruby_3_4; }) {
+bundlerApp {
   pname = "openvox";
   gemdir = ./.;
   exes = [ "puppet" ];
