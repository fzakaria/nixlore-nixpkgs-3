From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/users-groups: no need to invalidate nscd
Date: Wed, 10 Jul 2019 17:48:37 +0000
Message-ID: <64594.patch.4c141b3594cc@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594/commits/4c141b3594cc17c7d6b24201118e0a3e108e0bc9
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If /etc/passwd or /etc/group change while nscd is running, it will
automatically invalidate its caches for those files---unless someone has
gone to the trouble of turning off the `check-files` option for those
databases, in which case I'd hope they know what they're doing. (And if
somebody builds a kernel without inotify, the check won't happen
immediately, but again that's really their own fault.)

So update-users-groups.pl doesn't need to call `nscd --invalidate` after
writing either file.

Removing these calls lets us remove glibc.bin from the PATH that
activation snippets use.

Also, NixOS supports configurations without nscd, in which case these
calls are clearly unnecessary, albeit harmless.

Furthermore, it takes a fairly careful reading of Perl documentation to
determine that these uses of the `system` function do not invoke
/bin/sh. Since the activation snippet that calls this script doesn't
declare a dependency on the "binsh" snippet, I was concerned about
whether this was safe. Turns out it is safe, but deleting the calls
means nobody has to wonder.
---
 nixos/modules/config/update-users-groups.pl           | 2 --
 nixos/modules/system/activation/activation-script.nix | 1 -
 2 files changed, 3 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 7cc7345d2e3c..461a9c8d014b 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -177,7 +177,6 @@ my @lines = map { join(":", $_->{name}, $_->{password}, $_->{gid}, $_->{members}
     (sort { $a->{gid} <=> $b->{gid} } values(%groupsOut));
 updateFile($gidMapFile, encode_json($gidMap));
 updateFile("/etc/group", \@lines);
-system("nscd --invalidate group");
 
 # Generate a new /etc/passwd containing the declared users.
 my %usersOut;
@@ -247,7 +246,6 @@ foreach my $name (keys %usersCur) {
     (sort { $a->{uid} <=> $b->{uid} } (values %usersOut));
 updateFile($uidMapFile, encode_json($uidMap));
 updateFile("/etc/passwd", \@lines);
-system("nscd --invalidate passwd");
 
 
 # Rewrite /etc/shadow to add new accounts or remove dead ones.
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 25d4d2a77fb9..430ffcd4d39b 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -25,7 +25,6 @@ let
       gnugrep
       findutils
       getent
-      stdenv.cc.libc # nscd in update-users-groups.pl
       shadow
       nettools # needed for hostname
       utillinux # needed for mount and mountpoint
