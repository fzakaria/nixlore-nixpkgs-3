From: "rbasso" <rbasso@sharpgeeks.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exercism: init at 2.3.0
Date: Wed, 02 Nov 2016 19:16:52 +0000
Message-ID: <20106.patch.fa46c22354a4@nixpkgs.nixlore.dev>
In-Reply-To: <20106@nixpkgs.nixlore.dev>
References: <20106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20106/commits/fa46c22354a4461c9fab41b28ac427ec21c14c71
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/exercism/default.nix | 23 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/misc/exercism/default.nix

diff --git a/pkgs/applications/misc/exercism/default.nix b/pkgs/applications/misc/exercism/default.nix
new file mode 100644
index 000000000000..6ccae9d53601
--- /dev/null
+++ b/pkgs/applications/misc/exercism/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  name    = "exercism-${version}";
+  version = "2.3.0";
+
+  goPackagePath = "github.com/exercism/cli";
+
+  src = fetchFromGitHub {
+    owner  = "exercism";
+    repo   = "cli";
+    rev    = "v${version}";
+    sha256 = "1zhvvmsh5kw739kylk0bqj1wa6vjyahz43dlxdpv42h8gfiiksf5";
+  };
+
+  meta = with stdenv.lib; {
+   description = "A Go based command line tool for exercism.io";
+   homepage    = http://exercism.io/cli;
+   license     = licenses.mit;
+   maintainers = [ maintainers.rbasso ];
+   platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e0efdfe5a5f..0e0e04909f61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12749,6 +12749,8 @@ in
 
   evopedia = callPackage ../applications/misc/evopedia { };
 
+  exercism = callPackage ../applications/misc/exercism { };
+
   gpg-mdp = callPackage ../applications/misc/gpg-mdp { };
 
   keepassx = callPackage ../applications/misc/keepassx { };
