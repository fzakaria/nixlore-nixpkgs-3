From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paths-from-graph.pl: generate the hash of the store path
Date: Tue, 12 Sep 2017 13:43:41 +0000
Message-ID: <29274.patch.0f5f0ceee344@nixpkgs.nixlore.dev>
In-Reply-To: <29274@nixpkgs.nixlore.dev>
References: <29274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29274/commits/0f5f0ceee34427b3e38114b6bdeceb66a77909f9
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/paths-from-graph.pl | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/paths-from-graph.pl b/pkgs/build-support/kernel/paths-from-graph.pl
index 9a199a2b3044..f408e8574b81 100644
--- a/pkgs/build-support/kernel/paths-from-graph.pl
+++ b/pkgs/build-support/kernel/paths-from-graph.pl
@@ -70,7 +70,8 @@ elsif ($ENV{"printRegistration"} eq "1") {
     # --hash-given' / `nix-store --load-db'.
     foreach my $storePath (sort (keys %storePaths)) {
         print "$storePath\n";
-        print "0000000000000000000000000000000000000000000000000000000000000000\n"; # !!! fix
+        my $nixHash = "nix-hash --type sha256 " . $storePath;
+        print `$nixHash`;
         print "0\n"; # !!! fix	
         print "\n"; # don't care about preserving the deriver
         print scalar(@{$refs{$storePath}}), "\n";
