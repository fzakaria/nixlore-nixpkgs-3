From: "Peter Jones" <pjones@pmade.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] If container name is already unique, don't append "-0"
Date: Wed, 18 Nov 2015 17:53:30 +0000
Message-ID: <11130.patch.8d8af8e3af24@nixpkgs.nixlore.dev>
In-Reply-To: <11130@nixpkgs.nixlore.dev>
References: <11130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11130/commits/8d8af8e3af244186f5f9d427bd1e4e852b4d8c2b
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `--ensure-unique-name`, don't needlessly append `"-0"` if the
container name is already unique.

This is especially helpful with NixOps since when it deploys to a
container it uses `--ensure-unique-name`.  This means that the container
name will never match the deployment host due to the `"-0"`.  Having the
container name and the host name match isn't exactly a requirement, but
it's nice to have and a small change.
---
 nixos/modules/virtualisation/nixos-container.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 mode change 100644 => 100755 nixos/modules/virtualisation/nixos-container.pl

diff --git a/nixos/modules/virtualisation/nixos-container.pl b/nixos/modules/virtualisation/nixos-container.pl
old mode 100644
new mode 100755
index 004385f728c6..eda57a9751eb
--- a/nixos/modules/virtualisation/nixos-container.pl
+++ b/nixos/modules/virtualisation/nixos-container.pl
@@ -97,10 +97,10 @@ if ($action eq "create") {
     if ($ensureUniqueName) {
         my $base = $containerName;
         for (my $nr = 0; ; $nr++) {
-            $containerName = "$base-$nr";
             $confFile = "/etc/containers/$containerName.conf";
             $root = "/var/lib/containers/$containerName";
             last unless -e $confFile || -e $root;
+            $containerName = "$base-$nr";
         }
     }
 
