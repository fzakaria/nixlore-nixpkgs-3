From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tor-browser: specify meta.identifiers.cpe
Date: Sun, 20 Dec 2026 00:56:09 +0000
Message-ID: <604875.patch.5eb827b80c65@nixpkgs.nixlore.dev>
In-Reply-To: <604875@nixpkgs.nixlore.dev>
References: <604875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604875/commits/5eb827b80c65b42dfd342b1f23c8ac9993efd7f8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tor-browser/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 6e39a09f86f5..2de6381ed4aa 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -349,6 +349,9 @@ stdenv.mkDerivation rec {
     homepage = "https://www.torproject.org/";
     donationPage = "https://donate.torproject.org/";
     changelog = "https://gitlab.torproject.org/tpo/applications/tor-browser-build/-/raw/maint-${lib.versions.majorMinor version}/projects/browser/Bundle-Data/Docs-TBB/ChangeLog.txt";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "torproject" version // {
+      product = "tor_browser";
+    };
     platforms = lib.attrNames sources;
     maintainers = with lib.maintainers; [
       c4patino
