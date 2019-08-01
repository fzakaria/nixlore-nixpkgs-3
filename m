From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/couchdb: reenable test as the reason for deactivation was obsolete
Date: Thu, 01 Aug 2019 21:45:30 +0000
Message-ID: <65752.patch.e22bc57868a7@nixpkgs.nixlore.dev>
In-Reply-To: <65752@nixpkgs.nixlore.dev>
References: <65752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65752/commits/e22bc57868a7facb3b769af59310f2d9f17de460
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

couchdb uses recent spidermonkey and builds fine with it.
---
 nixos/tests/all-tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c3fa53ac544f..df1ef07b4da8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -56,7 +56,7 @@ in
   containers-physical_interfaces = handleTest ./containers-physical_interfaces.nix {};
   containers-restart_networking = handleTest ./containers-restart_networking.nix {};
   containers-tmpfs = handleTest ./containers-tmpfs.nix {};
-  #couchdb = handleTest ./couchdb.nix {}; # spidermonkey-1.8.5 is marked as broken
+  couchdb = handleTest ./couchdb.nix {};
   deluge = handleTest ./deluge.nix {};
   dhparams = handleTest ./dhparams.nix {};
   dnscrypt-proxy = handleTestOn ["x86_64-linux"] ./dnscrypt-proxy.nix {};
