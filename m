From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use proper arguments for chown
Date: Mon, 11 Jun 2018 19:33:38 +0000
Message-ID: <41858.patch.b6eb7c13bb12@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858/commits/b6eb7c13bb12b5cb663514e5d444ff9825ebcf43
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-users-groups.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 7260ccd4fc23..4a47414fe01d 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -220,7 +220,7 @@ foreach my $u (@{$spec->{users}}) {
         }
         if (defined $new_home && $u->{initialHomeContents}) {
             system("cp --recursive --preserve=mode --no-preserve=owner $u->{initialHomeContents}/. $u->{home}");
-            system("chown -R $u->{uid}, $u->{gid}, $u->{home}");
+            system("chown -R $u->{uid}:$u->{gid} $u->{home}");
         }
         chown $u->{uid}, $u->{gid}, $u->{home};
     }
