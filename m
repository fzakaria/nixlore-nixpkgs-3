From: "Matthew Harm Bekkema" <id@mbekkema.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upower: load config from /etc
Date: Tue, 03 Dec 2019 09:56:20 +0000
Message-ID: <74903.patch.56b4d68f92e9@nixpkgs.nixlore.dev>
In-Reply-To: <74903@nixpkgs.nixlore.dev>
References: <74903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74903/commits/56b4d68f92e9e3120b040855e255dbba57ebdbdb
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the process of making UPower.conf customizable (#73968), it came up
that UPower doesn't load its config from /etc by default.

The UPower derivation is modified to make it load its config from /etc
at runtime, but still install the default config to its nix store path
as before.

The UPower module is modified to symlink the default config into /etc.
---
 nixos/modules/services/hardware/upower.nix | 2 ++
 pkgs/os-specific/linux/upower/default.nix  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
index 5e7ac7a6e659..48d0f1e6aa93 100644
--- a/nixos/modules/services/hardware/upower.nix
+++ b/nixos/modules/services/hardware/upower.nix
@@ -54,6 +54,8 @@ in
 
     systemd.packages = [ cfg.package ];
 
+    environment.etc."UPower/UPower.conf".source = "${cfg.package}/etc/UPower/UPower.conf";
+
   };
 
 }
diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
index d787acae61b4..76c410d76e0a 100644
--- a/pkgs/os-specific/linux/upower/default.nix
+++ b/pkgs/os-specific/linux/upower/default.nix
@@ -52,12 +52,14 @@ stdenv.mkDerivation {
     "--with-systemdsystemunitdir=${placeholder "out"}/etc/systemd/system"
     "--with-systemdutildir=${placeholder "out"}/lib/systemd"
     "--with-udevrulesdir=${placeholder "out"}/lib/udev/rules.d"
+    "--sysconfdir=/etc"
   ];
 
   doCheck = false; # fails with "env: './linux/integration-test': No such file or directory"
 
   installFlags = [
     "historydir=$(TMPDIR)/foo"
+    "sysconfdir=$(out)/etc"
   ];
 
   meta = with stdenv.lib; {
