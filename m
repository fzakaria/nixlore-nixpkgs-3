From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/users-groups: fix handling of numeric groups
Date: Wed, 10 Jul 2019 17:48:35 +0000
Message-ID: <64594.patch.4985e7908f94@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594/commits/4985e7908f94abed053480c4ee3dffbee301069c
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although this feature isn't documented, it looks like
update-users-groups.pl is supposed to recognize a user's primary group
"name" that's composed entirely of digits as a GID instead.

However it did this only for single-digit GIDs, which I can't imagine is
what was intended.

So this patch generalizes it to accept GIDs of any length.
---
 nixos/modules/config/update-users-groups.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 05e954b6c35f..7cc7345d2e3c 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -185,7 +185,7 @@ foreach my $u (@{$spec->{users}}) {
     my $name = $u->{name};
 
     # Resolve the gid of the user.
-    if ($u->{group} =~ /^[0-9]$/) {
+    if ($u->{group} =~ /^[0-9]+$/) {
         $u->{gid} = $u->{group};
     } elsif (defined $groupsOut{$u->{group}}) {
         $u->{gid} = $groupsOut{$u->{group}}->{gid} // die;
