From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.gocd-agent: mark as broken
Date: Sun, 24 Nov 2019 21:56:06 +0000
Message-ID: <74082.patch.b62c02ce0453@nixpkgs.nixlore.dev>
In-Reply-To: <74082@nixpkgs.nixlore.dev>
References: <74082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74082/commits/b62c02ce0453d6e683623e0bbe18339cdd01dc68
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gocd-agent.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/gocd-agent.nix b/nixos/tests/gocd-agent.nix
index 105b6baa94e2..5b630a40736e 100644
--- a/nixos/tests/gocd-agent.nix
+++ b/nixos/tests/gocd-agent.nix
@@ -13,6 +13,10 @@ import ./make-test-python.nix ({ pkgs, ...} : {
   name = "gocd-agent";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ grahamc swarren83 ];
+
+    # gocd agent needs to register with the autoregister key created on first server startup,
+    # but NixOS module doesn't seem to allow to pass during runtime currently
+    broken = true;
   };
 
   nodes = {
