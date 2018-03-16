From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/kubernetes: also remove old test attribute
Date: Fri, 16 Mar 2018 22:01:59 +0000
Message-ID: <37199.patch.d48772a90e69@nixpkgs.nixlore.dev>
In-Reply-To: <37199@nixpkgs.nixlore.dev>
References: <37199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37199/commits/d48772a90e698aeaca4e983e1674e03a30935b60
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 9c9e0b4b2477..151d6f6f089b 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -300,7 +300,6 @@ in rec {
   ## kubernetes.e2e should eventually replace kubernetes.rbac when it works
   #tests.kubernetes.e2e = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/e2e.nix {};
   tests.kubernetes.rbac = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/rbac.nix {};
-  tests.kubernetes = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/default.nix {};
   tests.latestKernel.login = callTest tests/login.nix { latestKernel = true; };
   tests.ldap = callTest tests/ldap.nix {};
   #tests.lightdm = callTest tests/lightdm.nix {};
