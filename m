From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.ec2-config: mark as broken
Date: Mon, 10 Feb 2020 11:04:38 +0000
Message-ID: <79696.patch.97a32bcd082a@nixpkgs.nixlore.dev>
In-Reply-To: <79696@nixpkgs.nixlore.dev>
References: <79696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79696/commits/97a32bcd082a32f8a4de68121f86f878b9b4bc9e
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test wants to download things from the internet while building the
system. It can probably be fixed by ensuring these paths are present in
the initial nix-store.
---
 nixos/tests/ec2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index ad3755bb6e0e..df0672480168 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -108,6 +108,7 @@ in {
 
   boot-ec2-config = makeEc2Test {
     name         = "config-userdata";
+    meta.broken = true; # amazon-init wants to download from the internet while building the system
     inherit image;
     sshPublicKey = snakeOilPublicKey;
 
