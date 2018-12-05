From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imake: only use tradcpp on Darwin
Date: Wed, 05 Dec 2018 17:21:06 +0000
Message-ID: <51578.patch.cb68c65b9075@nixpkgs.nixlore.dev>
In-Reply-To: <51578@nixpkgs.nixlore.dev>
References: <51578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51578/commits/cb68c65b9075b65ccaa7fd07c2f546869f6a0b40
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/imake-setup-hook.sh | 4 +++-
 pkgs/servers/x11/xorg/overrides.nix       | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/x11/xorg/imake-setup-hook.sh b/pkgs/servers/x11/xorg/imake-setup-hook.sh
index 10f54198f7fb..889b8d16ed8a 100644
--- a/pkgs/servers/x11/xorg/imake-setup-hook.sh
+++ b/pkgs/servers/x11/xorg/imake-setup-hook.sh
@@ -1,4 +1,6 @@
-export IMAKECPP="@tradcpp@/bin/tradcpp"
+if [ -n "@tradcpp@" ]; then
+    export IMAKECPP="@tradcpp@/bin/tradcpp"
+fi
 
 imakeConfigurePhase() {
     runHook preConfigure
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 48e67ac74a80..6761624f3254 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -68,7 +68,7 @@ self: super:
       then "${tradcpp}/bin/cpp"
       else "gcc"}"' ''
     ];
-    inherit tradcpp;
+    tradcpp = if stdenv.isDarwin then tradcpp else "";
   });
 
   mkfontdir = super.mkfontdir.overrideAttrs (attrs: {
