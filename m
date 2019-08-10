From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic: Add libffi override
Date: Sat, 10 Aug 2019 04:45:28 +0000
Message-ID: <66417.patch.8f29000370b3@nixpkgs.nixlore.dev>
In-Reply-To: <66417@nixpkgs.nixlore.dev>
References: <66417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66417/commits/8f29000370b396638a6270993bae0931e4a1e789
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 108c6006fb64..34248068b549 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -72,6 +72,7 @@ in {
   ncurses = super.ncurses.override {
     enableStatic = true;
   };
+  libffi = super.libffi.overrideAttrs (old: { dontDisableStatic = true; });
   libxml2 = super.libxml2.override {
     enableShared = false;
     enableStatic = true;
