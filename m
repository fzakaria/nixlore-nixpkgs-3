From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: add size attribute for swap *files*
Date: Mon, 10 Jun 2019 18:42:54 +0000
Message-ID: <62963.patch.4d38e691daad@nixpkgs.nixlore.dev>
In-Reply-To: <62963@nixpkgs.nixlore.dev>
References: <62963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62963/commits/4d38e691daad73af2369bed6a8d3039ed42df717
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Up until now, the output has been the same for swap devices and swap
files:

  { device = "/var/swapfile"; }

Whereas for swap *files* it's more correct to output the size as well,
which is what this change does:

  { device = "/var/swapfile"; size = 8192; }

(The size attribute can be changed and NixOS will update the underlying
swap file size.)

Another option is to not output anything for swap *files*, since they
can be handled completely declaratively in configuration.nix.
---
 .../installer/tools/nixos-generate-config.pl  | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index b7e5b99a9e01..a851f96c8dfc 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -319,10 +319,22 @@ my @swapDevices;
 if (@swaps) {
     shift @swaps;
     foreach my $swap (@swaps) {
-        $swap =~ /^(\S+)\s/;
-        next unless -e $1;
-        my $dev = findStableDevPath $1;
-        push @swapDevices, "{ device = \"$dev\"; }";
+        my @fields = split ' ', $swap;
+        my $swapFilename = $fields[0];
+        my $swapType = $fields[1];
+        # +4(KiB) to compensate for difference between the size
+        # reported by stat and /proc/swaps (size of swapfile
+        # header?).
+        my $swapSizeMiB = ($fields[2] + 4) / 1024;
+        next unless -e $swapFilename;
+        my $dev = findStableDevPath $swapFilename;
+        if ($swapType =~ "partition") {
+            push @swapDevices, "{ device = \"$dev\"; }";
+        } elsif ($swapType =~ "file") {
+            push @swapDevices, "{ device = \"$dev\"; size = $swapSizeMiB; }";
+        } else {
+            die "Unsupported swap type: $swapType\n";
+        }
     }
 }
 
