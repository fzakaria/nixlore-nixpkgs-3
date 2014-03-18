From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test-driver: Set the date to the current time on boot
Date: Tue, 18 Mar 2014 02:06:10 +0000
Message-ID: <1977.patch.4e6eae45ee8c@nixpkgs.nixlore.dev>
In-Reply-To: <1977@nixpkgs.nixlore.dev>
References: <1977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1977/commits/4e6eae45ee8c2357acf3dc7e3caba9d86c2edeac
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should allow merging #1816
---
 nixos/lib/test-driver/test-driver.pl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/test-driver/test-driver.pl b/nixos/lib/test-driver/test-driver.pl
index 31f3281cefe0..84c8d6e4703d 100644
--- a/nixos/lib/test-driver/test-driver.pl
+++ b/nixos/lib/test-driver/test-driver.pl
@@ -52,6 +52,7 @@ sub createMachine {
     my ($args) = @_;
     my $vm = Machine->new({%{$args}, log => $log, redirectSerial => ($ENV{USE_SERIAL} // "0") ne "1"});
     $vms{$vm->name} = $vm;
+    $vm->execute("date -s @" . time);
     return $vm;
 }
 
