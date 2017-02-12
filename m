From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] service-runner: try to setuid when started as root
Date: Sun, 12 Feb 2017 14:40:05 +0000
Message-ID: <22702.patch.72afbc49cdec@nixpkgs.nixlore.dev>
In-Reply-To: <22702@nixpkgs.nixlore.dev>
References: <22702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22702/commits/72afbc49cdec3c9497f01c8f057bd39ba8c4709e
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/testing/service-runner.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/testing/service-runner.nix b/nixos/modules/testing/service-runner.nix
index dfe8b430e045..c8828a4a9a5c 100644
--- a/nixos/modules/testing/service-runner.nix
+++ b/nixos/modules/testing/service-runner.nix
@@ -9,6 +9,7 @@ let
       #! ${pkgs.perl}/bin/perl -w -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl
 
       use File::Slurp;
+      use POSIX;
 
       sub run {
           my ($cmd) = @_;
@@ -55,6 +56,19 @@ let
           die "$0: ExecStartPre failed with status $res\n" if $res;
       };
 
+      if ($< eq 0) {
+        my $user = '${service.serviceConfig.User or ""}';
+        if ($user ne "") {
+          my $uid = getpwnam($user);
+          setuid($uid) if $uid;
+        }
+        my $group = '${service.serviceConfig.Group or ""}';
+        if ($group ne "") {
+          my $gid = getgrnam($group);
+          setgid($gid) if $gid;
+        }
+      }
+
       # Run the ExecStart program.
       my $cmd = '${service.serviceConfig.ExecStart}';
       print STDERR "running ExecStart: $cmd\n";
