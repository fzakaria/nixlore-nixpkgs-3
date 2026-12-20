From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tor: specify meta.identifiers.cpe
Date: Sun, 20 Dec 2026 00:56:08 +0000
Message-ID: <604875.patch.cf54c47dfb82@nixpkgs.nixlore.dev>
In-Reply-To: <604875@nixpkgs.nixlore.dev>
References: <604875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604875/commits/cf54c47dfb82a942791c421581938299aa03a2f7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 3733df245f03..fb3353c30159 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -148,6 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       instant messaging clients, remote login, and other applications based on
       the TCP protocol.
     '';
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "torproject" finalAttrs.version;
     license = with lib.licenses; [
       bsd3
       gpl3Only
