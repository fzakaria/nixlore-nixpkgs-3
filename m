From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-packages: use lib.importJSON
Date: Wed, 09 Mar 2016 19:41:21 +0000
Message-ID: <13793.patch.2206a24caa60@nixpkgs.nixlore.dev>
In-Reply-To: <13793@nixpkgs.nixlore.dev>
References: <13793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13793/commits/2206a24caa609859e3d9385647708dfd7ec5bf08
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 4a97a54544cd..0c5e3a3013c8 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -8,7 +8,7 @@ let
 
   # When adding entries to the json file, please use `jq . < go-packages.json --sort-keys`
   # to canonicallize the data.
-  ghPackages = builtins.fromJSON (builtins.readFile ./go-packages.json);
+  ghPackages = stdenv.lib.importJSON ./go-packages.json;
 
   self = _self // overrides; _self = with self; {
 
