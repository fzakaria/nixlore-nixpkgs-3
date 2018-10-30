From: "Patrick Elliott" <patrick.d.elliott@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added native build dependencies for scuttlebot
Date: Tue, 30 Oct 2018 16:44:10 +0000
Message-ID: <49471.patch.b4c480c11d62@nixpkgs.nixlore.dev>
In-Reply-To: <49471@nixpkgs.nixlore.dev>
References: <49471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49471/commits/b4c480c11d62ae19eee10bc757e7b367e6d96c80
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default-v8.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/node-packages/default-v8.nix b/pkgs/development/node-packages/default-v8.nix
index 020992c86844..b4185e71d91d 100644
--- a/pkgs/development/node-packages/default-v8.nix
+++ b/pkgs/development/node-packages/default-v8.nix
@@ -82,6 +82,10 @@ nodePackages // {
     '';
   };
 
+  scuttlebot = nodePackages.scuttlebot.override {
+    buildInputs = [ pkgs.automake pkgs.autoconf nodePackages.node-gyp-build ];
+  };
+
   statsd = nodePackages.statsd.override {
     # broken with node v8, dead upstream,
     # see #45946 and https://github.com/etsy/statsd/issues/646
