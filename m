From: "Sergei Dolgov" <dolgovs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: enable the plugin for aarch64
Date: Sat, 04 May 2019 17:01:21 +0000
Message-ID: <60927.patch.851417a210ba@nixpkgs.nixlore.dev>
In-Reply-To: <60927@nixpkgs.nixlore.dev>
References: <60927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60927/commits/851417a210ba69b55b4f8501661eaa9b25e5fa40
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 is supported by the plugin since version 3.15.4 according to

  https://developers.hp.com/hp-linux-imaging-and-printing/release_notes

I have tested this change and it worked on my raspberry pi and with my
printer.

A minor caveat is that I had to revert to hplip 3.18.5 in order to be
able to build hplip itself for aarch64. The version 3.19.1 currently
fails to build on non-x86 because of

  https://bugs.launchpad.net/hplip/+bug/1785230

It is for this reason that I'm not adding aarch64-linux to the platforms
list for hplip in this commit.
---
 pkgs/misc/drivers/hplip/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index ea9554288091..c879a8a184be 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -34,12 +34,13 @@ let
     "x86_64-linux" = "x86_64";
     "armv6l-linux" = "arm32";
     "armv7l-linux" = "arm32";
+    "aarch64-linux" = "arm64";
   };
 
   hplipArch = hplipPlatforms."${stdenv.hostPlatform.system}"
     or (throw "HPLIP not supported on ${stdenv.hostPlatform.system}");
 
-  pluginArches = [ "x86_32" "x86_64" "arm32" ];
+  pluginArches = [ "x86_32" "x86_64" "arm32" "arm64" ];
 
 in
 
