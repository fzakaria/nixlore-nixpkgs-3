From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: systemd -> systemdLibs
Date: Tue, 29 Dec 2026 19:03:38 +0000
Message-ID: <609066.patch.350730d79302@nixpkgs.nixlore.dev>
In-Reply-To: <609066@nixpkgs.nixlore.dev>
References: <609066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609066/commits/350730d79302d2b22effd952d7e3a54a6489efc4
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

epmd, the only thing in erlang which has a systemd dependency, only uses
libsystemd. since the top-level `systemd` is going away, we want to have
this explicitly select `systemdLibs` accordingly.

autoconf reference:
- https://github.com/erlang/otp/blob/1e6efc923178b325414e23094f1a87053c28c5a1/erts/configure.ac#L325-L328
- https://github.com/erlang/otp/blob/1e6efc923178b325414e23094f1a87053c28c5a1/erts/configure.ac#L1869-L1894

also looked through the source for systemd-related things and saw
nothing that would indicate usage of the binaries. diffoscope does show
some differences, but only due to the changes of the store paths for
systemd. nothing looks like this should cause breakage.
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index d320647360d1..cb71041bc2f7 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -38,7 +38,7 @@
   perl,
   runtimeShell,
   stdenv,
-  systemd,
+  systemdLibs,
   unixodbc,
   wrapGAppsHook3,
   wxwidgets_3_2,
@@ -68,7 +68,7 @@ let
 
   enableSystemd =
     if (systemdSupport == null) then
-      lib.meta.availableOn stdenv.hostPlatform systemd
+      lib.meta.availableOn stdenv.hostPlatform systemdLibs
     else
       systemdSupport;
 
@@ -111,7 +111,7 @@ stdenv.mkDerivation {
   ++ optionals wxSupport wxPackages2
   ++ optionals odbcSupport [ unixodbc ]
   ++ optionals javacSupport [ openjdk11 ]
-  ++ optionals enableSystemd [ systemd ];
+  ++ optionals enableSystemd [ systemdLibs ];
 
   # disksup requires a shell
   postPatch = ''
