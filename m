From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] systemd: disable `withRemote` by default
Date: Tue, 29 Dec 2026 12:28:00 +0000
Message-ID: <608913.patch.7bbf9956b19a@nixpkgs.nixlore.dev>
In-Reply-To: <608913@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913/commits/7bbf9956b19a1d350e804da858a5597f85c7f2e9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This disables `libmicrohttpd` and `remote` support of systemd.
The use in systemd was the last remaining thing pulling in libmicrohttpd,
gnutls, and nettle into the default system closure.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e42f89ad8e95..e9d7e86a97ab 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -143,7 +143,7 @@
   withPolkit ? true,
   withPortabled ? true,
   withQrencode ? true,
-  withRemote ? true,
+  withRemote ? false,
   withResolved ? true,
   withShellCompletions ? true,
   withStorage ? true,
