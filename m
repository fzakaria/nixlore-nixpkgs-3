From: "SLNOS" <anonymous@wired>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] firefoxPackages: tor-browser: 6.5.2 -> 7.0.1, keep 6.5.2
Date: Mon, 04 Sep 2017 20:29:28 +0000
Message-ID: <28999.patch.26cf9e33fa3e@nixpkgs.nixlore.dev>
In-Reply-To: <28999@nixpkgs.nixlore.dev>
References: <28999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28999/commits/26cf9e33fa3eea054a89fa1397a0eabc655ac695
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/packages.nix   | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 20874ee030c1..83eb563a8e7e 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -95,7 +95,7 @@ rec {
 
 in rec {
 
-  tor-browser = common (rec {
+  tor-browser-6-5 = common (rec {
     pname = "tor-browser";
     version = "6.5.2";
     isTorBrowserLike = true;
@@ -113,4 +113,20 @@ in rec {
     ffmpegSupport = false;
   };
 
+  tor-browser-7-0 = common (rec {
+    pname = "tor-browser";
+    version = "7.0.1";
+    isTorBrowserLike = true;
+
+    # FIXME: fetchFromGitHub is not ideal, unpacked source is >900Mb
+    src = fetchFromGitHub {
+      owner = "SLNOS";
+      repo  = "tor-browser";
+      rev   = "tor-browser-52.3.0esr-7.0-1-slnos";
+      sha256 = "0szbf8gjbl4dnrb4igy4mq5858i1y6ki4skhdw63iqqdd8w9v4yv";
+    };
+  } // commonAttrs) {};
+
+  tor-browser = tor-browser-7-0;
+
 })
