From: "Pierre-Etienne Meunier" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/build-support/rust/build-rust-crate/default.nix
Date: Fri, 29 Nov 2019 18:32:48 +0000
Message-ID: <74664.patch.62af2199f93f@nixpkgs.nixlore.dev>
In-Reply-To: <74664@nixpkgs.nixlore.dev>
References: <74664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74664/commits/62af2199f93fdf2622a2f0b1069a476380e52ece
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Matthew Bauer <mjbauer95@gmail.com>
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 6ff6d86e0129..52cc90d4a85d 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -24,7 +24,7 @@ let
         in (if lib.lists.any (x: x == "lib") dep.crateType then
            if linked then
               " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}.rlib"
-	   else
+           else
 	      " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}.rmeta"
          else
            " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}${stdenv.hostPlatform.extensions.sharedLibrary}")
