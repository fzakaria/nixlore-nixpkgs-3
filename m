From: "SnVIZQ" <SnVIZQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Mon, 19 Oct 2020 04:21:12 +0000
Message-ID: <46541.c711523517@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-711523517
X-GitHub-Login: SnVIZQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124, I didn't have it there, so I've added it. No difference though. Rechecked it is enabled:
```
$ nixos-option services.lvm.boot.thin.enable
Value:
true

Default:
false

Type:
"boolean"

Example:
true

Description:
"Whether to enable support for booting from ThinLVs."

Declared by:
[ "/var/nixos/nixpkgs/nixos/modules/tasks/lvm.nix" ]

Defined by:
[ "/etc/nixos/configuration.nix" ]
```
I've also replaced thin_check with cache_check:
```
$ git diff
diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
index 2c3cc4c5467..db0076bdfda 100644
--- a/nixos/modules/tasks/lvm.nix
+++ b/nixos/modules/tasks/lvm.nix
@@ -43,12 +43,12 @@ in {

         extraUtilsCommands = ''
           copy_bin_and_libs ${pkgs.thin-provisioning-tools}/bin/pdata_tools
-          copy_bin_and_libs ${pkgs.thin-provisioning-tools}/bin/thin_check
+          copy_bin_and_libs ${pkgs.thin-provisioning-tools}/bin/cache_check
         '';
       };

       environment.etc."lvm/lvm.conf".text = ''
-        global/thin_check_executable = "${pkgs.thin-provisioning-tools}/bin/thin_check"
+        global/thin_check_executable = "${pkgs.thin-provisioning-tools}/bin/cache_check"
       '';
     })
     (mkIf (cfg.dmeventd.enable || cfg.boot.thin.enable) {
@@ -56,7 +56,7 @@ in {
           mkdir -p /etc/lvm
           cat << EOF >> /etc/lvm/lvm.conf
           ${optionalString cfg.boot.thin.enable ''
-            global/thin_check_executable = "$(command -v thin_check)"
+            global/thin_check_executable = "$(command -v cache_check)"
           ''}
           ${optionalString cfg.dmeventd.enable ''
             dmeventd/executable = "$(command -v false)"
```
... to see if would help, but nope... Still the same:
```
/nix/store/eee...eee-thin-provisioning-tools-0.9.0/bin/cache_check: execvp failed: No such file or directory
```
This looks to me like some lvm binary, which is trying to execute cache_check, is not properly adjusted. The old hack which replaces strings within binaries using perl voodoo:
```
  boot.initrd.extraUtilsCommands = ''
    # Put thin-provisioning-tools into extra-utils and patch lvm accordingly.
    # NOTE: this works only because thin-provisioning-tools string, including
    # version, is longer than extra-utils string. The difference is zeroed. If
    # it would be vice versa there is a chance it would not work because the
    # stuff after the full path to the tool would be overwritten. Although there
    # seem to be some other, documentation, string just behind the full path
    # name which might not be that important... Anyways, not spending time
    # to figure out how to avoid the patching in case it is not possible doing
    # the proper way.
    for BIN in ${pkgs.thin-provisioning-tools}/bin/*; do
      copy_bin_and_libs $BIN
      SRC="(?<all>/[a-zA-Z0-9/]+/[0-9a-z]{32}-[0-9a-z-.]+(?<exe>/bin/$(basename $BIN)))"
      REP="\"$out\" . \$+{exe} . \"\\x0\" x (length(\$+{all}) - length(\"$out\" . \$+{exe}))"
      PRP="s,$SRC,$REP,ge"
      ${pkgs.perl}/bin/perl -p -i -e "$PRP" $out/bin/lvm
    done
  '';
  boot.initrd.extraUtilsCommandsTest = ''
    # The thin-provisioning-tools use pdata_tools binary as a link target of
    # supported utils so it is enough to check only one, the others should
    # "just" work...
    $out/bin/pdata_tools cache_check -V
  '';

```
works fine though.
