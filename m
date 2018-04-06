From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: correct missing icons for wrapped firefox-bin packages.
Date: Fri, 06 Apr 2018 18:40:29 +0000
Message-ID: <38523.patch.66d798874f68@nixpkgs.nixlore.dev>
In-Reply-To: <38523@nixpkgs.nixlore.dev>
References: <38523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38523/commits/66d798874f684e3ec7634ce52143f5c723a3c22f
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox-bin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 3a6dd626ac69..618a62cb24c4 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -169,6 +169,9 @@ stdenv.mkDerivation {
       # wrapFirefox expects "$out/lib" instead of "$out/usr/lib"
       ln -s "$out/usr/lib" "$out/lib"
 
+      # as well as a firefox directory in lib without suffix.
+      ln -s "$out/usr/lib/firefox-bin-${version}" "$out/lib/firefox"
+
       gappsWrapperArgs+=(--argv0 "$out/bin/.firefox-wrapped")
     '';
 
