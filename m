From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.riak: add filalex77 as a maintainer
Date: Mon, 25 Nov 2019 09:52:12 +0000
Message-ID: <74124.patch.3b0a0ad3b1de@nixpkgs.nixlore.dev>
In-Reply-To: <74124@nixpkgs.nixlore.dev>
References: <74124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74124/commits/3b0a0ad3b1de68795a6ee076c54972f2f9787a91
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/riak.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/riak.nix b/nixos/tests/riak.nix
index 01baf656d145..6915779e7e9c 100644
--- a/nixos/tests/riak.nix
+++ b/nixos/tests/riak.nix
@@ -1,5 +1,8 @@
 import ./make-test-python.nix ({ lib, pkgs, ... }: {
   name = "riak";
+  meta = with lib.maintainers; {
+    maintainers = [ filalex77 ];
+  };
 
   machine = {
     services.riak.enable = true;
