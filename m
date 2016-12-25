From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/88] nixos/tests/storage: Pass system to storage eval
Date: Sun, 25 Dec 2016 06:11:02 +0000
Message-ID: <21403.patch.c0c04ca1d380@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/c0c04ca1d3800625b8e0b8d351e5d3f528ce5fcb
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following test failure on i686-linux:

https://headcounter.org/hydra/build/1562265/nixlog/13/raw

The reason we get an exec format error here is that we evaluate the
storage spec using the host system while the rest is evaluaten using the
system attribute from the test's args.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/storage.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/storage.nix b/nixos/tests/storage.nix
index 374de1594d98..da14447d8d1a 100644
--- a/nixos/tests/storage.nix
+++ b/nixos/tests/storage.nix
@@ -15,6 +15,7 @@ let
         lib.genList (lib.const 4096) (attrs.diskImages or 2);
       environment.etc."nixpart.json".source = (import ../lib/eval-config.nix {
         modules = pkgs.lib.singleton attrs.config;
+        inherit system;
       }).config.system.build.nixpart-spec;
     };
 
