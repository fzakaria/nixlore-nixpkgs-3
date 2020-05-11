From: "Elan Kugelmass" <elan@pdtpartners.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cortextool: init at 0.1.4
Date: Mon, 11 May 2020 21:55:41 +0000
Message-ID: <87627.patch.42c82cf94151@nixpkgs.nixlore.dev>
In-Reply-To: <87627@nixpkgs.nixlore.dev>
References: <87627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87627/commits/42c82cf94151579349a14426d7dc3bf5ad96f8b9
X-GitHub-Login: ekpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 pkgs/servers/monitoring/cortex/cortextool.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/servers/monitoring/cortex/cortextool.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 58ca670ad424..31742f55e4cd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2248,6 +2248,12 @@
     githubId = 411447;
     name = "Leo Gaspard";
   };
+  ekpdt = {
+    email = "nix@pdtpartners.com";
+    github = "ekpdt";
+    githubId = 64796365;
+    name = "Elan Kugelmass";
+  };
   elasticdog = {
     email = "aaron@elasticdog.com";
     github = "elasticdog";
diff --git a/pkgs/servers/monitoring/cortex/cortextool.nix b/pkgs/servers/monitoring/cortex/cortextool.nix
new file mode 100644
index 000000000000..12ff1d51f5f6
--- /dev/null
+++ b/pkgs/servers/monitoring/cortex/cortextool.nix
@@ -0,0 +1,34 @@
+{ lib, buildGoModule, fetchFromGitHub, go }:
+
+buildGoModule rec {
+  pname = "cortextool";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "grafana";
+    repo = "cortextool";
+    sha256 = "0p3g418bg6agk6manibazlb2rplv8253z5gka5nb37jvccz6k38v";
+  };
+
+  modSha256 = "0wpmn6clmsb5ird9h8wx6njg6xgpmw80zx4dbpmifsgirldi5yjd";
+
+  buildFlagsArray =''
+    -ldflags=
+        -X main.Version=${version}
+        -X main.Revision=unknown
+        -X main.Branch=unknown
+        -X main.BuildUser=nix@nixpkgs
+        -X main.BuildDate=unknown
+        -X main.GoVersion=${lib.getVersion go}
+    '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "A powerful command line tool for interacting with cortex";
+    homepage = "https://github.com/grafana/cortextool";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ekpdt ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7998b7ac437f..3af74a92f6a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15488,6 +15488,8 @@ in
 
   couchpotato = callPackage ../servers/couchpotato {};
 
+  cortextool = callPackage ../servers/monitoring/cortex/cortextool.nix {};
+
   dex-oidc = callPackage ../servers/dex { };
 
   doh-proxy = callPackage ../servers/dns/doh-proxy {
