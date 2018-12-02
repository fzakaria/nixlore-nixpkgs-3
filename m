From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cockroachdb: supply defaultText for the package option
Date: Sun, 02 Dec 2018 21:33:52 +0000
Message-ID: <51409.patch.d680753e6e7a@nixpkgs.nixlore.dev>
In-Reply-To: <51409@nixpkgs.nixlore.dev>
References: <51409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51409/commits/d680753e6e7a11cb89121d75479a0374712cc4f6
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/cockroachdb.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
index 1bc20a258045..8de1e78633d5 100644
--- a/nixos/modules/services/databases/cockroachdb.nix
+++ b/nixos/modules/services/databases/cockroachdb.nix
@@ -149,6 +149,7 @@ in
       package = mkOption {
         type = types.package;
         default = pkgs.cockroachdb;
+        defaultText = "pkgs.cockroachdb";
         description = ''
           The CockroachDB derivation to use for running the service.
           
