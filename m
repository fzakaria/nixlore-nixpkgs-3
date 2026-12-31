From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixosTests.sysinit-reactivation: fix race between services
Date: Thu, 31 Dec 2026 01:29:31 +0000
Message-ID: <609670.patch.cf648b99f8a9@nixpkgs.nixlore.dev>
In-Reply-To: <609670@nixpkgs.nixlore.dev>
References: <609670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609670/commits/cf648b99f8a973933f124588a18a433f19872421
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

post-sysinit.service needs a file created by
pre-sysinit-after-tmpfiles.service. The former starts after
sysinit.target at boot and after sysinit-reactivation.target during a
switch. Neither target waited for pre-sysinit-after-tmpfiles.service, so
the test failed occasionally.
---
 nixos/tests/sysinit-reactivation.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/sysinit-reactivation.nix b/nixos/tests/sysinit-reactivation.nix
index 335d7ad8d4ca..d019fbc012f4 100644
--- a/nixos/tests/sysinit-reactivation.nix
+++ b/nixos/tests/sysinit-reactivation.nix
@@ -62,6 +62,10 @@ in
           "systemd-tmpfiles-setup.service"
           "systemd-tmpfiles-resetup.service"
         ];
+        before = [
+          "sysinit.target"
+          "sysinit-reactivation.target"
+        ];
         unitConfig.DefaultDependencies = false;
         serviceConfig.Type = "oneshot";
         serviceConfig.RemainAfterExit = true;
