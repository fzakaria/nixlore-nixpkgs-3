From: "Pierre-Etienne Meunier" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/build-support/rust/build-rust-crate/default.nix
Date: Fri, 29 Nov 2019 18:32:49 +0000
Message-ID: <74664.patch.92c68e1fd3ea@nixpkgs.nixlore.dev>
In-Reply-To: <74664@nixpkgs.nixlore.dev>
References: <74664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74664/commits/92c68e1fd3ea618e913370fdc79abc843b3a9555
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Matthew Bauer <mjbauer95@gmail.com>
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 52cc90d4a85d..decdfa8d875a 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -25,7 +25,7 @@ let
            if linked then
               " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}.rlib"
            else
-	      " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}.rmeta"
+             " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}.rmeta"
          else
            " --extern ${name}=${dep.lib}/lib/lib${extern}-${dep.metadata}${stdenv.hostPlatform.extensions.sharedLibrary}")
       ) dependencies);
