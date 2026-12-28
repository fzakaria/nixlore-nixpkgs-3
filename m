From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.wireguard: fix flaky dynamic-refresh test
Date: Mon, 28 Dec 2026 07:41:27 +0000
Message-ID: <608378.patch.53acb9bdb5cb@nixpkgs.nixlore.dev>
In-Reply-To: <608378@nixpkgs.nixlore.dev>
References: <608378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608378/commits/53acb9bdb5cb89484abd9ae1a6ec4e736278bf64
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wireguard/dynamic-refresh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/wireguard/dynamic-refresh.nix b/nixos/tests/wireguard/dynamic-refresh.nix
index fe7fcb5305c4..8daca26a3af7 100644
--- a/nixos/tests/wireguard/dynamic-refresh.nix
+++ b/nixos/tests/wireguard/dynamic-refresh.nix
@@ -72,6 +72,8 @@ in
           };
         };
 
+        networking.extraHosts = lib.mkOverride 60 "192.168.1.${toString nodes.server.virtualisation.test.nodeNumber} server";
+
         specialisation.update-hosts.configuration = {
           networking.extraHosts =
             let
