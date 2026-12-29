From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] systemd: disable `withRemote` by default
Date: Tue, 29 Dec 2026 12:28:00 +0000
Message-ID: <608913.patch.4e5394702cee@nixpkgs.nixlore.dev>
In-Reply-To: <608913@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913/commits/4e5394702ceecc2e248734ab4fd7718e2885b6a6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229122800.er9UhxAb6rwfQHWhvtTE6VNSEqK5f5mhIxd_Tt9l6kU@z>

This disables `libmicrohttpd` and `remote` support of systemd.
The use in systemd was the last remaining thing pulling in libmicrohttpd,
gnutls, and nettle into the default system closure.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 9a3f01572e32..420e3727f660 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -149,7 +149,7 @@
   withPolkit ? true,
   withPortabled ? true,
   withQrencode ? true,
-  withRemote ? true,
+  withRemote ? false,
   withReport ? true,
   withResolved ? true,
   # Enable Rust components (currently systemd-keyring-setup). Upstream does not
