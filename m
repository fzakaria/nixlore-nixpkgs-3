From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Collecting systemd units execution times in NixOS tests
Date: Thu, 04 Oct 2018 19:18:07 +0000
Message-ID: <47883.patch.0094fca65e8c@nixpkgs.nixlore.dev>
In-Reply-To: <47883@nixpkgs.nixlore.dev>
References: <47883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47883/commits/0094fca65e8c908d1c6b6519353cb86cfcd6c4b0
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the end of the NixOS test, exection times of all systemd units
are collected. This is implemented by using the `systemd-analyze
blame` command.

A new section is added to the log.html file. This section contains,
for each VM, the list of running units ordered by time to init.
---
 nixos/lib/test-driver/Machine.pm     | 10 ++++++++++
 nixos/lib/test-driver/test-driver.pl |  7 +++++++
 2 files changed, 17 insertions(+)

diff --git a/nixos/lib/test-driver/Machine.pm b/nixos/lib/test-driver/Machine.pm
index a00fe25c2b8e..fa2cdc02cf30 100644
--- a/nixos/lib/test-driver/Machine.pm
+++ b/nixos/lib/test-driver/Machine.pm
@@ -396,6 +396,16 @@ sub systemctl {
     return $self->execute("systemctl $q");
 }
 
+sub systemdAnalyzeBlame {
+    my ($self) = @_;
+    my ($status, $lines) = $self->execute("systemd-analyze blame");
+    return undef if $status != 0;
+    foreach my $line (split /\n/ ,$lines) {
+        $line =~ s/\s*//;
+        $self->log($line);
+    }
+}
+
 # Fail if the given systemd unit is not in the "active" state.
 sub requireActiveUnit {
     my ($self, $unit) = @_;
diff --git a/nixos/lib/test-driver/test-driver.pl b/nixos/lib/test-driver/test-driver.pl
index a3354fb0e1eb..b0074d03bf50 100644
--- a/nixos/lib/test-driver/test-driver.pl
+++ b/nixos/lib/test-driver/test-driver.pl
@@ -122,6 +122,13 @@ sub runTests {
         $term->WriteHistory;
     }
 
+    $log->nest("collecting systemd units exection time", sub {
+        foreach my $vm (values %vms) {
+            next unless $vm->isUp();
+            $vm->systemdAnalyzeBlame();
+        }
+    });
+
     # Copy the kernel coverage data for each machine, if the kernel
     # has been compiled with coverage instrumentation.
     $log->nest("collecting coverage data", sub {
