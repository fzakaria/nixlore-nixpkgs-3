From: "Kyle Copperfield" <kmcopper@danwin1210.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hardened: build sandbox incompatible with namespaces
Date: Tue, 19 Nov 2019 15:24:33 +0000
Message-ID: <73763.patch.00ac71ab1932@nixpkgs.nixlore.dev>
In-Reply-To: <73763@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763/commits/00ac71ab1932b395452209627011a32a63d81897
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables the build sandbox by default to avoid incompatibility with
defaulting user namespaces to false. Ideally there would be some kind of
linux kernel feature that allows us to trust nix-daemon builders to
allow both nix sandbox builds and disabling untrusted naemspaces at the
same time.
---
 nixos/modules/profiles/hardened.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index f7b2f5c7fc1e..33e4ddc3fb41 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -20,6 +20,8 @@ with lib;
 
   security.allowUserNamespaces = mkDefault false;
 
+  nix.useSandbox = mkDefault false;
+
   security.protectKernelImage = mkDefault true;
 
   security.allowSimultaneousMultithreading = mkDefault false;
