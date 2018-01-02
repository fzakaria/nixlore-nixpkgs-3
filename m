From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gauge: init at 0.9.6
Date: Tue, 02 Jan 2018 09:32:06 +0000
Message-ID: <33316.patch.52cdee8ebfd6@nixpkgs.nixlore.dev>
In-Reply-To: <33316@nixpkgs.nixlore.dev>
References: <33316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33316/commits/52cdee8ebfd64f73dff928b30335d126a092d5f2
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/gauge/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/gauge/default.nix

diff --git a/pkgs/development/tools/gauge/default.nix b/pkgs/development/tools/gauge/default.nix
new file mode 100644
index 000000000000..f1533f551b2e
--- /dev/null
+++ b/pkgs/development/tools/gauge/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  name = "gauge-${version}";
+  version = "0.9.6";
+
+  goPackagePath = "github.com/getgauge/gauge";
+
+  src = fetchFromGitHub {
+    owner = "getgauge";
+    repo = "gauge";
+    rev = "v${version}";
+    sha256 = "0p2bnrzgx616jbyr9h4h9azaq7ry63z4qkwgy0ivwrpmhfqfqwmh";
+  };
+
+  meta = with stdenv.lib; {
+   description = "Light weight cross-platform test automation";
+   homepage    = http://gauge.org;
+   license     = licenses.gpl3;
+   maintainers = [ maintainers.vdemeester ];
+   platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7512da925b86..b1a5bd8dcc9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2238,6 +2238,8 @@ with pkgs;
 
   garmintools = callPackage ../development/libraries/garmintools {};
 
+  gauge = callPackage ../development/tools/gauge { };
+
   gawk = callPackage ../tools/text/gawk {
     inherit (darwin) locale;
   };
