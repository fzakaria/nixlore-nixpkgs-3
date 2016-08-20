From: "J Phani Mahesh" <phanimahesh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] wmsystemtray: switch sf downloads to mirror://
Date: Sat, 20 Aug 2016 14:22:16 +0000
Message-ID: <17868.patch.3b79ab30a599@nixpkgs.nixlore.dev>
In-Reply-To: <17868@nixpkgs.nixlore.dev>
References: <17868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17868/commits/3b79ab30a599113e0d69ffd13be659c8aa48ed18
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows fallback to all configured mirrors for sourceforge
to download, instead of relying on just downloads.sourceforge.net
---
 .../window-managers/windowmaker/dockapps/wmsystemtray.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix b/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix
index c28d090e0bd7..e7994eaf05f7 100644
--- a/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix
+++ b/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix
@@ -3,7 +3,7 @@
 stdenv.mkDerivation {
   name = "wmsystemtray-1.4";
   src = fetchurl {
-     url = http://sourceforge.net/projects/wmsystemtray/files/wmsystemtray/wmsystemtray-1.4.tar.gz;
+     url = mirror://sourceforge/project/wmsystemtray/wmsystemtray/wmsystemtray-1.4.tar.gz;
      sha256 = "8edef43691e9fff071000e29166c7c1ad420c0956e9068151061e881c8ac97e9";
   };
 
