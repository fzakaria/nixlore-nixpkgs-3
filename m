From: "Sheena Artrip" <sheena.artrip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos config: Add environment.xdg.mimeTypes
Date: Tue, 13 Sep 2016 07:40:11 +0000
Message-ID: <18551.patch.25419026327e@nixpkgs.nixlore.dev>
In-Reply-To: <18551@nixpkgs.nixlore.dev>
References: <18551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18551/commits/25419026327e0b8a23b546388cd11312635e6678
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-mime-pkg.pl |  66 ++++++++++++++
 nixos/modules/config/xdg.nix            | 116 ++++++++++++++++++++++++
 nixos/modules/module-list.nix           |   1 +
 3 files changed, 183 insertions(+)
 create mode 100644 nixos/modules/config/update-mime-pkg.pl
 create mode 100644 nixos/modules/config/xdg.nix

diff --git a/nixos/modules/config/update-mime-pkg.pl b/nixos/modules/config/update-mime-pkg.pl
new file mode 100644
index 000000000000..53835da965be
--- /dev/null
+++ b/nixos/modules/config/update-mime-pkg.pl
@@ -0,0 +1,66 @@
+use strict;
+use File::Path qw(make_path);
+use File::Slurp;
+use JSON;
+
+# NOTE: originally started as something invoked as part
+# of activation, similar to the user-groups script.
+#
+# now that it is is a package, I guess I can port this away from
+# perl?
+
+my $out = $ARGV[1];
+
+# Read in the declared mime types
+my $spec = decode_json(read_file($ARGV[0]));
+
+my $outfile = "$out/share/mime/packages/nix-decl-types.xml";
+
+my %declOut;
+foreach my $t (@{$spec->{types}}) {
+	my $name = $t->{name};
+
+	my $alias = $t->{alias} eq "" ? "" : "<alias type=\"$t->{alias}\"/>";
+
+	my $commentPairs = $t->{comment};
+	my $comments = "";
+
+	$comments = join("\n", map {
+		my $l = $_ eq "" ? "" : " xml:lang=\"$_\"";
+		"<comment$l>$commentPairs->{$_}</comment>";
+	} keys %$commentPairs);
+
+	my @globList = @{$t->{globs}};
+	my $globs = join("\n", map { "<glob pattern=\"$_\"/>" } @globList);
+
+	my $sc = $t->{"sub-class-of"};
+	my $subClassOf = $sc eq "" ? "" : "<sub-class-of type=\"$sc\"/>";
+
+	my $magic = ""; ##TODO: magic hasn't been done yet
+
+	##TODO: icons
+	##TODO: xml prettify
+
+$declOut{$name} = <<END;
+<mime-type type="$name">
+$comments
+$globs
+$subClassOf
+$magic
+$alias
+</mime-type>
+END
+
+}
+
+my $body = join("\n", sort(values %declOut));
+
+my $fullBody = <<END;
+<?xml version="1.0" encoding="UTF-8"?>
+<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+	$body
+</mime-info>
+END
+
+write_file($outfile, { binmode => ':utf8' }, $fullBody)
+
diff --git a/nixos/modules/config/xdg.nix b/nixos/modules/config/xdg.nix
new file mode 100644
index 000000000000..2f2a7a47b59e
--- /dev/null
+++ b/nixos/modules/config/xdg.nix
@@ -0,0 +1,116 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.environment.xdg;
+
+  mimeTypeOpts = { name, config, ... }: {
+    options = {
+
+      name = mkOption {
+        type = types.str;
+        description = ''
+           The name of the mime-type. If undefined, the name of the
+           attribute set will be used.
+        '';
+      };
+
+      comment = mkOption {
+        type = types.loaOf types.str;
+        description = ''
+           The localized descriptions of the types.
+        '';
+      };
+
+      sub-class-of = mkOption {
+        type = types.str;
+        description = ''
+          The mime type name that this is a sub-class of.
+        '';
+      };
+
+      globs = mkOption {
+        type = types.listOf types.str;
+        description = ''
+          The list of patterns that this file can match.
+        '';
+      };
+
+      alias = mkOption {
+        type = types.str;
+        description = "Alias of this type";
+        default = "";
+      };
+
+      magic = mkOption {
+        type = types.listOf types.optionSet;
+        default = [];
+        description = ''
+          The identifying bits that identifies a files contents.
+        '';
+      };
+    };
+    config = mkMerge [ { name = mkDefault name; } ];
+  };
+
+  spec = pkgs.writeText "xdg-mime-types.json" (builtins.toJSON {
+    types = mapAttrsToList (n: t:
+      { inherit (t)
+          name comment sub-class-of globs alias magic;
+      }) cfg.mimeTypes;
+  });
+
+  match = {}: {};
+
+in
+{
+
+  ##### interface
+
+  options.environment.xdg = {
+    mimeTypes = mkOption {
+      default = {};
+      type = types.loaOf types.optionSet;
+      example = {
+        "audio/ogg" = {
+          comment = {
+            "en" = "Ogg Audio";
+            "de" = "Ogg-Audio";
+          };
+          sub-class-of = "application/ogg";
+          globs = [ "*.oga" "i*.ogg" ".*opus" ];
+          alias = "audio/x-ogg";
+          magic = [
+            match { value="OggS"; type="string"; offset="0"; }
+          ];
+        };
+      };
+      description = ''
+        Custom mime-types to be created.
+      '';
+      options = [ mimeTypeOpts ];
+    };
+  };
+
+  ##### implementation
+
+  config = {
+
+    environment.systemPackages = [
+      (pkgs.stdenv.mkDerivation {
+        src = spec;
+        name = "nix-mimetypes";
+        builder = pkgs.writeText "builder.sh" ''
+           ${pkgs.coreutils}/bin/mkdir -p $out/share/mime/packages
+           ${pkgs.perl}/bin/perl -w \
+             -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl \
+             -I${pkgs.perlPackages.JSON}/lib/perl5/site_perl \
+             ${./update-mime-pkg.pl} ${spec} "$out"
+        '';
+      })
+    ];
+  };
+}
+
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 41615a8a9dc3..0e273b1544a9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -24,6 +24,7 @@
   ./config/unix-odbc-drivers.nix
   ./config/users-groups.nix
   ./config/vpnc.nix
+  ./config/xdg.nix
   ./config/zram.nix
   ./hardware/all-firmware.nix
   ./hardware/cpu/amd-microcode.nix
