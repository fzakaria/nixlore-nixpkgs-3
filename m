From: "Emanuel Evans" <mail@emanuel.industries>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convox: init at 20171007002353
Date: Fri, 13 Oct 2017 00:05:26 +0000
Message-ID: <30377.patch.3f55063c2814@nixpkgs.nixlore.dev>
In-Reply-To: <30377@nixpkgs.nixlore.dev>
References: <30377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30377/commits/3f55063c28148738a06542928d88e6d87bb54455
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       |  1 +
 pkgs/development/tools/convox/default.nix | 24 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/convox/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 4b4c1d2b507a..62e52b743d1e 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -556,6 +556,7 @@
   sheganinans = "Aistis Raulinaitis <sheganinans@gmail.com>";
   shell = "Shell Turner <cam.turn@gmail.com>";
   shlevy = "Shea Levy <shea@shealevy.com>";
+  shosti = "Emanuel Evans <mail@emanuel.industries>";
   siddharthist = "Langston Barrett <langston.barrett@gmail.com>";
   sifmelcara = "Ming Chuan <ming@culpring.com>";
   sigma = "Yann Hodique <yann.hodique@gmail.com>";
diff --git a/pkgs/development/tools/convox/default.nix b/pkgs/development/tools/convox/default.nix
new file mode 100644
index 000000000000..56875df21748
--- /dev/null
+++ b/pkgs/development/tools/convox/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, buildGoPackage }:
+
+buildGoPackage rec {
+  name = "convox-${version}";
+  version = "20171007002353";
+
+  meta = with stdenv.lib; {
+    description = "Open-source PaaS";
+    homepage = https://convox.com;
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ shosti ];
+  };
+
+  goPackagePath = "github.com/convox/rack";
+  subPackages = [ "cmd/convox" ];
+
+  src = fetchFromGitHub {
+    owner = "convox";
+    repo = "rack";
+    rev = version;
+    sha256 = "1pggvcrq68jp9z0041jwc14i89bs69zgglbfbyk5lz8xgm4476l6";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd3eef00f037..b9bd895955cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -920,6 +920,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation AddressBook;
   };
 
+  convox = callPackage ../development/tools/convox { };
+
   coturn = callPackage ../servers/coturn { };
 
   coursier = callPackage ../development/tools/coursier {};
