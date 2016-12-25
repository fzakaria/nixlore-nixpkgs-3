From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/88] lvm2: Set a default fallback profile dir
Date: Sun, 25 Dec 2016 06:10:11 +0000
Message-ID: <21403.patch.fc76501a6675@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/fc76501a66758e491aad30985560a679d003263d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example the following fails on NixOS:

lvcreate --profile thin-performance ...

It tries to look for a thin-performance.profile file in
/etc/lvm/profile, which by default doesn't exist.

So in order to make those profiles work we now set a default profile
directory which is used if lvm doesn't have a configuration file.

Tested against the tests.installer.lvm NixOS VM test.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
Cc: @7c6f434c
---
 pkgs/os-specific/linux/lvm2/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 3e08025700de..9dcf9373ed23 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -20,6 +20,14 @@ stdenv.mkDerivation rec {
     "--enable-cmdlib"
   ] ++ stdenv.lib.optional enable_dmeventd " --enable-dmeventd";
 
+  # Make sure we use the default profile dir within the package if we don't
+  # have a valid /etc/lvm/lvm.conf.
+  postPatch = ''
+    sed -i -e '/get_default_\(unconfigured_\)\?config_profile_dir_CFG/,/^}/ {
+      /^{/,/^}/c { return "'"$out/etc/lvm/profile"'"; }
+    }' lib/config/config.c
+  '';
+
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ libudev libuuid ];
 
@@ -34,6 +42,7 @@ stdenv.mkDerivation rec {
     "systemd_dir=$(out)/lib/systemd"
     "systemd_unit_dir=$(systemd_dir)/system"
     "systemd_generator_dir=$(systemd_dir)/system-generators"
+    "DEFAULT_PROFILE_DIR=$(out)/etc/lvm/profile"
   ];
 
   installFlags = [ "confdir=$(out)/etc/lvm" "DEFAULT_SYS_DIR=$(confdir)" ];
