From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.trezor-agent: add optional-dependencies.ble
Date: Mon, 06 Jul 2026 07:37:07 +0000
Message-ID: <538899.patch.4b1e1200c4b7@nixpkgs.nixlore.dev>
In-Reply-To: <538899@nixpkgs.nixlore.dev>
References: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899/commits/4b1e1200c4b77611000a10b1f664056fc07ae316
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trezorlib can reach the Trezor Safe 7 over Bluetooth when bleak is
available.

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
---
 pkgs/development/python-modules/trezor-agent/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/trezor-agent/default.nix b/pkgs/development/python-modules/trezor-agent/default.nix
index f3449587e5f8..455126b88a40 100644
--- a/pkgs/development/python-modules/trezor-agent/default.nix
+++ b/pkgs/development/python-modules/trezor-agent/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage (finalAttrs: {
     trezor
   ];
 
+  optional-dependencies = {
+    # Bluetooth, for the Trezor Safe 7
+    ble = trezor.optional-dependencies.ble;
+  };
+
   doCheck = false;
   pythonImportsCheck = [ "trezor_agent" ];
 
