From: "Aaron Vodney" <apvodney@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u9fs service: start after network.target
Date: Mon, 01 Jul 2019 03:19:32 +0000
Message-ID: <63973.patch.cc83a0d0812e@nixpkgs.nixlore.dev>
In-Reply-To: <63973@nixpkgs.nixlore.dev>
References: <63973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63973/commits/cc83a0d0812e2b31acd37315554ca59bca091a2b
X-GitHub-Login: TabithaVF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/u9fs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/network-filesystems/u9fs.nix b/nixos/modules/services/network-filesystems/u9fs.nix
index 4f37fc2a9e5c..77961b78cadb 100644
--- a/nixos/modules/services/network-filesystems/u9fs.nix
+++ b/nixos/modules/services/network-filesystems/u9fs.nix
@@ -55,6 +55,7 @@ in
       sockets.u9fs = {
         description = "U9fs Listening Socket";
         wantedBy = [ "sockets.target" ];
+        after = [ "network.target" ];
         inherit (cfg) listenStreams;
         socketConfig.Accept = "yes";
       };
