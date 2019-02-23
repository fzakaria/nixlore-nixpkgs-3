From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xorg.xf86inputlibinput: remove (?!) override of source
Date: Sat, 23 Feb 2019 18:08:36 +0000
Message-ID: <56252.patch.e063f54568d2@nixpkgs.nixlore.dev>
In-Reply-To: <56252@nixpkgs.nixlore.dev>
References: <56252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56252/commits/e063f54568d2f9cf6ea420c3b739315f29dd9e1d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the wrong place for this and is outdated anyway,
so was forcing us to use this older version.
---
 pkgs/servers/x11/xorg/overrides.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index bd529c178f4f..c368fa8ea6ef 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -342,11 +342,6 @@ self: super:
   });
 
   xf86inputlibinput = super.xf86inputlibinput.overrideAttrs (attrs: rec {
-    name = "xf86-input-libinput-0.28.0";
-    src = fetchurl {
-      url = "mirror://xorg/individual/driver/${name}.tar.bz2";
-      sha256 = "189h8vl0005yizwrs4d0sng6j8lwkd3xi1zwqg8qavn2bw34v691";
-    };
     outputs = [ "out" "dev" ];
     buildInputs = attrs.buildInputs ++ [ libinput ];
     installFlags = "sdkdir=\${dev}/include/xorg";
