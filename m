From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/switch-to-configuration: support shells which aren't POSIX compliant
Date: Sun, 02 Sep 2018 11:10:35 +0000
Message-ID: <45945.patch.ceb170769cef@nixpkgs.nixlore.dev>
In-Reply-To: <45945@nixpkgs.nixlore.dev>
References: <45945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45945/commits/ceb170769cefbadea56cdc4705b5d4c71456227c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fish' doesn't support the `ENVVAR=foo my cmd' notation which breaks
`nixos-rebuild switch':

```
fish: Unsupported use of '='. To run '/nix/store/dzn7zyf1dhxlvrbpgn yn7di58zvfblrq-systemd-239/bin/systemctl'
with a modified environment, please use
'env XDG_RUNTIME_DIR=/run/user/1000 /nix/store/dzn7zyf1dhxlvrbpgnyn7di58zvfblrq-systemd-239/bin/systemctl…'
```

The issue can be solved by adding an `export' statement and run the
command after that.

Fixes #45897
---
 nixos/modules/system/activation/switch-to-configuration.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index b3fe6caf62dc..dd3d3c1c7e45 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -419,7 +419,7 @@ while (my $f = <$listActiveUsers>) {
     my ($uid, $name) = ($+{uid}, $+{user});
     print STDERR "reloading user units for $name...\n";
 
-    system("su", "-l", $name, "-c", "XDG_RUNTIME_DIR=/run/user/$uid @systemd@/bin/systemctl --user daemon-reload");
+    system("su", "-l", $name, "-c", "export XDG_RUNTIME_DIR=/run/user/$uid; @systemd@/bin/systemctl --user daemon-reload");
 }
 
 close $listActiveUsers;
