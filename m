From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] firefoxPackages.tor-browser: add a reference to the upstream ticket
Date: Sat, 11 Jan 2020 10:43:19 +0000
Message-ID: <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507/commits/6d2e2b4eac112ecb56624b5c51b5b01c9b863f8b
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 798e9533d1d4..f9ffbfd0e594 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -305,6 +305,7 @@ in rec {
 
     # tor-browser versions > 9.0 integrate tor-launcher and tor-button, which this derivation does not need
     # but disabling it with the following configure flag does not actually work, hence the rather hacky patch
+    # https://trac.torproject.org/projects/tor/ticket/33135
     patches = [
       (fetchpatch {
         url = "https://github.com/SLNOS/tor-browser/commit/87c24c7709e2c7657f8a304635e7fb18429229de.patch";
