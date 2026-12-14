From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.NetSSLeay: 1.92 -> 1.97_01
Date: Mon, 14 Dec 2026 04:31:31 +0000
Message-ID: <602181.patch.258c027ede9d@nixpkgs.nixlore.dev>
In-Reply-To: <602181@nixpkgs.nixlore.dev>
References: <602181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602181/commits/258c027ede9d1ce3db8dae84b03270b0149c721b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/radiator-software/p5-net-ssleay/blob/1.97_01/Changes
diff: https://github.com/radiator-software/p5-net-ssleay/compare/1.92...1.97_01

the principal motivation is to get support for openssl 4, as part of our
ongoing migration to openssl 4 by default. here, we're attempting to
upgrade to the 1.97_01 prerelease to do so, as there's no apparent
timeline for a stable 1.98 release.

there is arguably some risk to doing so, given it's, yknow, not
officially released. however, looking at the commits between 1.96 and
1.97_01, there are fairly few and all relatively small and well-scoped.
most of it is introducing changes to functions that are conditional on
#define, which doesn't seem too bad.

additionally, this release has been tested in the wild. fedora 45+,
which is on openssl 4, current applies upstream pr 553 as a patch:
https://src.fedoraproject.org/rpms/perl-Net-SSLeay/blob/0b682b92e316198786e1eb2f6523e6d3ee55f99e/f/553.patch.
this is the large majority of changes in 1.96...1.97_01. personally,
we'd rather take the additional test fixes that are part of 1.97_01
rather than just apply that patch, but we could upgrade to 1.96 and
apply a similar patch instead.
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 85528cc9b47b..86f00c9af1e1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26669,10 +26669,10 @@ with self;
 
   NetSSLeay = buildPerlPackage {
     pname = "Net-SSLeay";
-    version = "1.92";
+    version = "1.97_01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-1.92.tar.gz";
-      hash = "sha256-R8LyswDy5xYtcdaZ9jPdajWwYloAy9qMUKwBFEqTlqk=";
+      url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-1.97_01.tar.gz";
+      hash = "sha256-G2Rj0KW3NuzaOTMQxeS9BVCDFJNxF7f0m0yQ7PGkbN4=";
     };
     buildInputs = [
       pkgs.openssl
