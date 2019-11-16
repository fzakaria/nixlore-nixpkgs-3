From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] NixOS Python test driver: use builtins.currentSystem
Date: Sat, 16 Nov 2019 13:09:47 +0000
Message-ID: <73496.patch.7283e0b36d50@nixpkgs.nixlore.dev>
In-Reply-To: <73496@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496/commits/7283e0b36d5004bee9126be63847eaa8edb908c2
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the impure currentSystem for convenience when testing/building the
driver.
---
 nixos/lib/testing-python.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 902a4ca0f2c4..59b67d53a115 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -1,4 +1,4 @@
-{ system
+{ system ? builtins.currentSystem
 , pkgs ? import ../.. { inherit system config; }
   # Use a minimal kernel?
 , minimal ? false
