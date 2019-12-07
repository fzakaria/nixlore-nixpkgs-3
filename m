From: "Bernardo Meurer" <meurerbernardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird: enable wayland support
Date: Sat, 07 Dec 2019 09:42:56 +0000
Message-ID: <75143.patch.d4f5cbd3c0d9@nixpkgs.nixlore.dev>
In-Reply-To: <75143@nixpkgs.nixlore.dev>
References: <75143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75143/commits/d4f5cbd3c0d97c691e48c275531eb8198ba759ab
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/thunderbird/default.nix          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
index 78ed553ccd87..bdc774ce8b55 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
@@ -9,6 +9,7 @@
 , runtimeShell
 , cargo, rustc, rust-cbindgen, llvmPackages, nasm
 , enableGTK3 ? false, gtk3, gnome3, wrapGAppsHook, makeWrapper
+, waylandSupport ? true, libxkbcommon
 , enableCalendar ? true
 , debugBuild ? false
 , # If you want the resulting program to call itself "Thunderbird" instead
@@ -43,7 +44,8 @@ in stdenv.mkDerivation rec {
       libevent libstartup_notification /* cairo */
       icu libpng jemalloc nasm
     ]
-    ++ lib.optionals enableGTK3 [ gtk3 gnome3.adwaita-icon-theme ];
+    ++ lib.optionals enableGTK3 [ gtk3 gnome3.adwaita-icon-theme ]
+    ++ lib.optional waylandSupport libxkbcommon;
 
   # from firefox + m4 + wrapperTool
   # llvm is for llvm-objdump
@@ -86,7 +88,7 @@ in stdenv.mkDerivation rec {
       "--disable-updater"
       "--enable-jemalloc"
       "--disable-gconf"
-      "--enable-default-toolkit=cairo-gtk${if enableGTK3 then "3" else "2"}"
+      "--enable-default-toolkit=cairo-gtk${if enableGTK3 then "3${lib.optionalString waylandSupport "-wayland"}" else "2"}"
       "--enable-js-shell"
     ]
       ++ lib.optional enableCalendar "--enable-calendar"
