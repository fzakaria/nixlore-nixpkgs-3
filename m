From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@maschinenpsychologe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unison: use ocaml 4.02
Date: Thu, 28 Jul 2016 21:47:02 +0000
Message-ID: <17352.patch.6b576b08ae14@nixpkgs.nixlore.dev>
In-Reply-To: <17352@nixpkgs.nixlore.dev>
References: <17352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17352/commits/6b576b08ae14cda9ce48ebe798ba44936626e95a
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The format values of ocaml 4.01 and 4.02 are not compatible.
As most distributions now use 4.02 NixOS should also build
unison with 4.02 to be compatible.

ref: #17209
ref: https://bugs.archlinux.org/task/43241

closes #17278

Signed-off-by: Maximilian Güntner <code@maschinenpsychologe.de>
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c236d7538ed6..0dd865b4e01f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14879,6 +14879,7 @@ in
   unison = callPackage ../applications/networking/sync/unison {
     inherit (ocamlPackages) lablgtk;
     enableX11 = config.unison.enableX11 or true;
+    ocaml = config.unison.ocaml or pkgs.ocaml_4_02;
   };
 
   unpaper = callPackage ../tools/graphics/unpaper { };
