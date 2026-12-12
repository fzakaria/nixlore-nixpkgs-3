From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] dnsmasq: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:59 +0000
Message-ID: <601400.patch.e3e15a71b1d7@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e3e15a71b1d7112203cc92a7d5551628c9f42b9e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151959.mHJr68R7-LBZrp3yEY-DveKZcxJdyzjynEGWgF3wwhU@z>

---
 pkgs/by-name/dn/dnsmasq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index e757543b412a..60905a9809a2 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
-  nettle,
+  nettle_4,
   libidn2,
   libnetfilter_conntrack,
   nftables,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    nettle
+    nettle_4
     libidn2
   ]
   ++ lib.optionals dbusSupport [ dbus ]
