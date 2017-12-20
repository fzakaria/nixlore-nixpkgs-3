From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vte-ng: don't run configure as part of autogen, since it runs w/o args
Date: Wed, 20 Dec 2017 20:07:59 +0000
Message-ID: <32910.patch.d0fc44e87a17@nixpkgs.nixlore.dev>
In-Reply-To: <32910@nixpkgs.nixlore.dev>
References: <32910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32910/commits/d0fc44e87a17f840154bfb3e669770462e6ef9af
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could alternatively pass arguments here as well,
but there seems little point in running configure twice.
---
 pkgs/desktops/gnome-3/core/vte/ng.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/core/vte/ng.nix b/pkgs/desktops/gnome-3/core/vte/ng.nix
index 73bbba3e72bc..c40972e955fa 100644
--- a/pkgs/desktops/gnome-3/core/vte/ng.nix
+++ b/pkgs/desktops/gnome-3/core/vte/ng.nix
@@ -11,7 +11,7 @@ gnome3.vte.overrideAttrs (oldAttrs: rec {
     sha256 = "0i6hfzw9sq8521kz0l7lld2km56r0bfp1hw6kxq3j1msb8z8svcf";
   };
 
-  preConfigure = oldAttrs.preConfigure + "; ./autogen.sh";
+  preConfigure = oldAttrs.preConfigure + "; NOCONFIGURE=1 ./autogen.sh";
 
   nativeBuildInputs = oldAttrs.nativeBuildInputs or []
     ++ [ gtk_doc autoconf automake gettext libtool gperf ];
