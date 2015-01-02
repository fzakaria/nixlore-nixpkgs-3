From: "Kovacsics Robert (rmk35)" <rmk35@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added program ddate, discordian date.
Date: Fri, 02 Jan 2015 12:39:14 +0000
Message-ID: <5528.patch.5afa9616056f@nixpkgs.nixlore.dev>
In-Reply-To: <5528@nixpkgs.nixlore.dev>
References: <5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5528/commits/5afa9616056fc18c76adf3444c74288bce374e32
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ddate converts normal dates to Discordian dates
---
 pkgs/tools/misc/ddate/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/misc/ddate/default.nix

diff --git a/pkgs/tools/misc/ddate/default.nix b/pkgs/tools/misc/ddate/default.nix
new file mode 100644
index 000000000000..3626876ae97c
--- /dev/null
+++ b/pkgs/tools/misc/ddate/default.nix
@@ -0,0 +1,20 @@
+{stdenv, fetchgit, cmake} :
+
+stdenv.mkDerivation {
+  name = "ddate-0.2.2";
+  src = fetchgit {
+    url = "https://github.com/bo0ts/ddate";
+    rev = "refs/tags/v0.2.2";
+    sha256 = "1mv7x8g6ddzspcxghzz5dsxrj0x7bw5hc9yvqbl9va9z7nahwv80";
+  };
+
+  buildInputs = [ cmake ];
+
+  meta = {
+    homepage = https://github.com/bo0ts/ddate;
+    description = "Discordian version of the date program";
+    license = stdenv.lib.licenses.publicDomain;
+    maintainers = with stdenv.lib.maintainers; [kovirobi];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e73cdd56d16..1e0c8d4754ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -693,6 +693,8 @@ let
 
   datamash = callPackage ../tools/misc/datamash { };
 
+  ddate = callPackage ../tools/misc/ddate { };
+
   direnv = callPackage ../tools/misc/direnv { };
 
   discount = callPackage ../tools/text/discount { };
