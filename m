From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/pppd: add description for peers, unbreaks metrics job and channel
Date: Wed, 16 Oct 2019 23:43:58 +0000
Message-ID: <71271.patch.b563ba0b4fdd@nixpkgs.nixlore.dev>
In-Reply-To: <71271@nixpkgs.nixlore.dev>
References: <71271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71271/commits/b563ba0b4fddf443f351571633f6951e17dd048b
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.pppd.peers was lacking a description, causing a trace warning
resulting in a parse error in the metrics job.

(cherry picked from commit 0256080d11b53acef115d7547ad3e33e7a879e10)
---
 nixos/modules/services/networking/pppd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
index db1359117644..e96c27bd84b4 100644
--- a/nixos/modules/services/networking/pppd.nix
+++ b/nixos/modules/services/networking/pppd.nix
@@ -23,6 +23,7 @@ in
 
       peers = mkOption {
         default = {};
+        description = "pppd peers.";
         type = types.attrsOf (types.submodule (
           { name, ... }:
           {
