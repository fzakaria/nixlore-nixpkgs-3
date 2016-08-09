From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/installer.nix: include the nixos manual rather than it's dependencies
Date: Tue, 09 Aug 2016 16:27:47 +0000
Message-ID: <17616.patch.6900476b05e0@nixpkgs.nixlore.dev>
In-Reply-To: <17616@nixpkgs.nixlore.dev>
References: <17616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17616/commits/6900476b05e02d588bf2da16ef9fffd6842482e4
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 1df2c651f9bc..1f9407151294 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -203,13 +203,10 @@ let
             # need must be included in the VM.
             system.extraDependencies = with pkgs;
               [ sudo
-                libxml2.bin
-                libxslt.bin
-                docbook5
-                docbook5_xsl
                 unionfs-fuse
                 ntp
                 nixos-artwork
+                nixos-manpages
                 perlPackages.XMLLibXML
                 perlPackages.ListCompare
 
