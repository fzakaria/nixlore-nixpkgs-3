From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] mepo: drop
Date: Mon, 14 Dec 2026 19:41:08 +0000
Message-ID: <602442.patch.0f8c4cb44dc7@nixpkgs.nixlore.dev>
In-Reply-To: <602442@nixpkgs.nixlore.dev>
References: <602442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602442/commits/0f8c4cb44dc73dfbe4769ad7ec037beb828358cb
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mepo/package.nix | 105 -------------------------------
 pkgs/top-level/aliases.nix       |   1 +
 2 files changed, 1 insertion(+), 105 deletions(-)
 delete mode 100644 pkgs/by-name/me/mepo/package.nix

diff --git a/pkgs/by-name/me/mepo/package.nix b/pkgs/by-name/me/mepo/package.nix
deleted file mode 100644
index d2fc9166a9ce..000000000000
--- a/pkgs/by-name/me/mepo/package.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromSourcehut,
-  SDL2,
-  SDL2_gfx,
-  SDL2_image,
-  SDL2_ttf,
-  busybox,
-  curl,
-  geoclue2-with-demo-agent,
-  gpsd,
-  jq,
-  makeWrapper,
-  mobroute,
-  ncurses,
-  pkg-config,
-  util-linux,
-  xwininfo,
-  zenity,
-  zig_0_14,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mepo";
-  version = "1.3.4";
-
-  src = fetchFromSourcehut {
-    owner = "~mil";
-    repo = "mepo";
-    rev = finalAttrs.version;
-    hash = "sha256-1NE8lADvcxWGi01kxYW2tCOhnVee+T76ITvwSj6M5DM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    zig_0_14
-    makeWrapper
-  ];
-
-  buildInputs = [
-    curl
-    SDL2
-    SDL2_gfx
-    SDL2_image
-    SDL2_ttf
-    jq
-    ncurses
-  ];
-
-  doCheck = true;
-
-  postInstall = ''
-    install -d $out/share/doc/mepo
-    $out/bin/mepo -docmd > $out/share/doc/mepo/documentation.md
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/mepo_ui_menu_user_pin_updater.sh \
-      --replace-fail /usr/libexec/geoclue-2.0 ${geoclue2-with-demo-agent}/libexec/geoclue-2.0
-    substituteInPlace $out/bin/mepo_ui_central_menu.sh \
-      --replace-fail "grep mepo_" "grep '^\.mepo_\|^mepo_'" \
-      --replace-fail " ls " " ls -a " #circumvent wrapping for script detection
-    for program in $out/bin/* ; do
-      wrapProgram $program \
-        --suffix PATH : $out/bin:${
-          lib.makeBinPath [
-            busybox
-            curl
-            gpsd
-            jq
-            mobroute
-            ncurses
-            util-linux
-            xwininfo
-            zenity
-          ]
-        }
-    done
-  '';
-
-  meta = {
-    homepage = "https://mepo.lrdu.org";
-    description = "Fast, simple, and hackable OSM map viewer";
-    longDescription = ''
-      Mepo is a fast, simple, and hackable OSM map viewer for desktop & mobile
-      Linux devices (like the PinePhone, Librem 5, postmarketOS devices etc.)
-      and both environment's various user interfaces (Wayland & X
-      inclusive). Environments supported include Phosh, Sxmo, Plasma Mobile,
-      desktop X, and desktop Wayland. Mepo works both offline and online,
-      features a minimalist both touch/mouse and keyboard compatible interface,
-      and offers a UNIX-philosophy inspired underlying design, exposing a
-      powerful JSON API to allow the user to change & add functionality
-      such as adding their own search & routing scripts,
-      add arbitrary buttons/keybindings to the UI, and more.
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      sikmir
-      McSinyx
-      laalsaas
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d9efd0e42d75..aeaec297f65e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1887,6 +1887,7 @@ mapAliases {
   mellowplayer = throw "'mellowplayer' has been removed as it was discontinued upstream in 2021."; # Added 2026-02-10
   melmatcheq.lv2 = melmatcheq-lv2; # Added 2025-09-27
   melonDS = warnAlias "'melonDS' has been renamed to 'melonds'" melonds; # Added 2026-02-08
+  mepo = throw "'mepo' has been removed as it depended on Zig 0.14"; # Added 2026-12-14
   meshlab-unstable = throw "meshlab-unstable has been removed, as it was behind meshlab"; # Added 2025-09-21
   metaBuildEnv = throw "'metaBuildEnv' has been removed, due to it being ancient unmaintained software"; # Added 2026-02-11
   metal-cli = throw "'metal-cli' has been removed as the upstream is archived and Equinix Metal is EOL"; # Added 2026-11-04
