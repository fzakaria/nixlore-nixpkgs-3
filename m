From: "Julien Langlois" <yourstruly@julienlanglois.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Comment about handling widevine in default.nix.
Date: Fri, 03 May 2019 05:16:31 +0000
Message-ID: <60833.patch.7d9578819bcd@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833/commits/7d9578819bcdb18216ce2ed66a4176592bbbb0bd
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index a5baa69bcfa7..f099ddbff737 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -92,6 +92,10 @@ in let
 
   version = chromium.browser.version;
 
+  # This is here because we want to add the widevine shared object at the last
+  # minute in order to avoid a full rebuild of chromium. Additionally, this
+  # isn't in `browser.nix` so we can avoid having to re-expose attributes of
+  # the chromium derivation (see above: we introspect `sandboxExecutableName`).
   chromiumWV = let browser = chromium.browser; in if enableWideVine then
     runCommand (browser.name + "-wv") { version = browser.version; }
       ''
