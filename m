From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/kubernetes: make tests discoverable from release.nix
Date: Fri, 16 Mar 2018 22:01:57 +0000
Message-ID: <37199.patch.a9b5980aa4ab@nixpkgs.nixlore.dev>
In-Reply-To: <37199@nixpkgs.nixlore.dev>
References: <37199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37199/commits/a9b5980aa4abb6685624e3d80bda487d22d0efd3
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix                  | 5 ++++-
 nixos/tests/kubernetes/default.nix | 7 -------
 2 files changed, 4 insertions(+), 8 deletions(-)
 delete mode 100644 nixos/tests/kubernetes/default.nix

diff --git a/nixos/release.nix b/nixos/release.nix
index 1db2da511441..cb1cc8b7cfe8 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -292,7 +292,10 @@ in rec {
   tests.kernel-copperhead = callTest tests/kernel-copperhead.nix {};
   tests.kernel-latest = callTest tests/kernel-latest.nix {};
   tests.kernel-lts = callTest tests/kernel-lts.nix {};
-  tests.kubernetes = hydraJob (import tests/kubernetes/default.nix { system = "x86_64-linux"; });
+  tests.kubernetes.dns = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/dns.nix {};
+  ## kubernetes.e2e should eventually replace kubernetes.rbac when it works
+  #tests.kubernetes.e2e = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/e2e.nix {};
+  tests.kubernetes.rbac = callSubTestsOnTheseSystems ["x86_64-linux"] tests/kubernetes/rbac.nix {};
   tests.latestKernel.login = callTest tests/login.nix { latestKernel = true; };
   tests.ldap = callTest tests/ldap.nix {};
   #tests.lightdm = callTest tests/lightdm.nix {};
diff --git a/nixos/tests/kubernetes/default.nix b/nixos/tests/kubernetes/default.nix
deleted file mode 100644
index a801759bf582..000000000000
--- a/nixos/tests/kubernetes/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ system ? builtins.currentSystem }:
-{
-  dns = import ./dns.nix { inherit system; };
-  # e2e = import ./e2e.nix { inherit system; };  # TODO: make it pass
-  # the following test(s) can be removed when e2e is working:
-  rbac = import ./rbac.nix { inherit system; };
-}
