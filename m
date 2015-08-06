From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perl-inc-latest: init at 0.500
Date: Thu, 06 Aug 2015 21:37:25 +0000
Message-ID: <9147.patch.08c9a519d998@nixpkgs.nixlore.dev>
In-Reply-To: <9147@nixpkgs.nixlore.dev>
References: <9147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9147/commits/08c9a519d9986269cf58d8ba58d451c9d946fca7
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8f1b0bf3c480..1b3cdf99fd0c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4712,6 +4712,20 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  inclatest = buildPerlPackage {
+    name = "inc-latest-0.500";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/D/DA/DAGOLDEN/inc-latest-0.500.tar.gz;
+      sha256 = "daa905f363c6a748deb7c408473870563fcac79b9e3e95b26e130a4a8dc3c611";
+    };
+    meta = {
+      homepage = https://github.com/dagolden/inc-latest;
+      description = "Use modules bundled in inc/ if they are newer than installed ones";
+      license = [ stdenv.lib.licenses.asl20 ];
+      maintainers = [ maintainers.rycee ];
+    };
+  };
+
   IOAll = buildPerlPackage {
     name = "IO-All-0.60";
     src = fetchurl {
