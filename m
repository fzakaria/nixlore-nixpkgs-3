From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/user-account: add static uid for alice
Date: Fri, 22 Nov 2019 20:45:53 +0000
Message-ID: <73938.patch.e2ea8152cc6f@nixpkgs.nixlore.dev>
In-Reply-To: <73938@nixpkgs.nixlore.dev>
References: <73938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73938/commits/e2ea8152cc6f26f67484c80e533e9d980beab78c
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of tests assume that the alice user
will have a uid of 1000. Let's make that
a guarantee and be able to reference this value.
---
 nixos/tests/common/user-account.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/common/user-account.nix b/nixos/tests/common/user-account.nix
index 9cd531a1f96c..a57ee2d59ae3 100644
--- a/nixos/tests/common/user-account.nix
+++ b/nixos/tests/common/user-account.nix
@@ -4,6 +4,7 @@
     { isNormalUser = true;
       description = "Alice Foobar";
       password = "foobar";
+      uid = 1000;
     };
 
   users.users.bob =
