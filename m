From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] datadog-trace-agent: add new package
Date: Sat, 03 Jun 2017 12:21:18 +0000
Message-ID: <26350.patch.9ba108dfb4fc@nixpkgs.nixlore.dev>
In-Reply-To: <26350@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350/commits/9ba108dfb4fc0e2d6cbdb56795e01e260fe3c3ab
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to support datadog application tracing.
---
 .../dd-agent/datadog-trace-agent.nix          | 15 ++++
 pkgs/tools/networking/dd-agent/default.nix    |  5 +-
 pkgs/tools/networking/dd-agent/trace-deps.nix | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 94 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/dd-agent/datadog-trace-agent.nix
 create mode 100644 pkgs/tools/networking/dd-agent/trace-deps.nix

diff --git a/pkgs/tools/networking/dd-agent/datadog-trace-agent.nix b/pkgs/tools/networking/dd-agent/datadog-trace-agent.nix
new file mode 100644
index 000000000000..a6e16d955ac5
--- /dev/null
+++ b/pkgs/tools/networking/dd-agent/datadog-trace-agent.nix
@@ -0,0 +1,15 @@
+{ buildGoPackage, fetchFromGitHub, go, rake, git, writeText }:
+
+let version = "5.12.3";
+in
+buildGoPackage {
+  name = "datadog-trace-agent";
+  src = fetchFromGitHub {
+    owner = "datadog";
+    repo = "datadog-trace-agent";
+    rev = version;
+    sha256 = "14qjkzmcvismzm9xkc8wns05c6986agxyiddvpn2dh0af60llx1z";
+  };
+  goPackagePath = "github.com/DataDog/datadog-trace-agent";
+  goDeps = ./trace-deps.nix;
+}
diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
index 338804aa26b8..db13263c2ca9 100644
--- a/pkgs/tools/networking/dd-agent/default.nix
+++ b/pkgs/tools/networking/dd-agent/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, pythonPackages
-, sysstat, unzip, makeWrapper
+, sysstat, unzip, makeWrapper, datadog-trace-agent
 # We need extraBuildInputs as we want to be able to override this
 # package with python packages _and_ have the produced binaries
 # wrapper with their PYTHONPATH. This means overrideAttrs is not
@@ -115,6 +115,9 @@ in stdenv.mkDerivation rec {
     wrapProgram $out/bin/dd-jmxfetch \
       --prefix PYTHONPATH : $PYTHONPATH
 
+    # Make sure to include trace-agent binary so APM can work.
+    ln -s ${datadog-trace-agent}/bin/agent $out/bin/trace-agent
+
     patchShebangs $out
   '';
 
diff --git a/pkgs/tools/networking/dd-agent/trace-deps.nix b/pkgs/tools/networking/dd-agent/trace-deps.nix
new file mode 100644
index 000000000000..ecbccce84a67
--- /dev/null
+++ b/pkgs/tools/networking/dd-agent/trace-deps.nix
@@ -0,0 +1,73 @@
+[ { goPackagePath = "github.com/cihub/seelog";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cihub/seelog";
+      rev = "d2c6e5aa9fbfdd1c624e140287063c7730654115";
+      sha256 = "0ab9kyrh51x1x71z37pwjsla0qv11a1qv697xafyc4r5nq5hds6p";
+    };
+  }
+  { goPackagePath = "github.com/DataDog/datadog-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/DataDog/datadog-go";
+      rev = "a9c7a9896c1847c9cc2b068a2ae68e9d74540a5d";
+      sha256 = "1m1vpi2s22dqcq0fqhfp3skzkmsbmhzyiw2kh2dw6ii7qimy8zki";
+    };
+  }
+  { goPackagePath = "github.com/go-ini/ini";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-ini/ini";
+      rev = "74bdc99692c3408cb103221e38675ce8fda0a718";
+      sha256 = "0ad93rznilmd1hw20nlkr7ywi3sbd299mynf4db20k5yl34r3498";
+    };
+  }
+  { goPackagePath = "github.com/golang/tools";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/tools";
+      rev = "219e654bb7266d3b73c4610ed24c33d12560826a";
+      sha256 = "05gj9l8i30iw3yrxsxl6b3bxcxmczw2ghk8i5v96d2ngkzgn5qsz";
+    };
+  }
+  { goPackagePath = "github.com/philhofer/fwd";
+    fetch = {
+      type = "git";
+      url = "https://github.com/philhofer/fwd";
+      rev = "98c11a7a6ec829d672b03833c3d69a7fae1ca972";
+      sha256 = "1vp52nxmnh3acmxa2izlwcly65apm7fmiil76vzijakni36nxi8h";
+    };
+  }
+  { goPackagePath = "github.com/shirou/gopsutil";
+    fetch = {
+      type = "git";
+      url = "https://github.com/shirou/gopsutil";
+      rev = "70a1b78fe69202d93d6718fc9e3a4d6f81edfd58";
+      sha256 = "04qbzj7r7ahq6s407lh9rb3xagbnaj5wp79siq49qkiz3101kfdb";
+    };
+  }
+  { goPackagePath = "github.com/shirou/w32";
+    fetch = {
+      type = "git";
+      url = "https://github.com/shirou/w32";
+      rev = "bb4de0191aa41b5507caa14b0650cdbddcd9280b";
+      sha256 = "0xh5vqblhr2c3mlaswawx6nipi4rc2x73rbdvlkakmgi0nnl50m4";
+    };
+  }
+  { goPackagePath = "github.com/StackExchange/wmi";
+    fetch = {
+      type = "git";
+      url = "https://github.com/StackExchange/wmi";
+      rev = "e542ed97d15e640bdc14b5c12162d59e8fc67324";
+      sha256 = "0x8l0v8x6n3y97lx7m50j3bnvf3pnpr02bbxig5lyw99ygrkr0yb";
+    };
+  }
+  { goPackagePath = "github.com/tinylib/msgp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/tinylib/msgp";
+      rev = "362bfb3384d53ae4d5dd745983a4d70b6d23628c";
+      sha256 = "0b39cp417ndznkfwdqcbh89f9x3ml4rn7kf4l4als7vqrrwk7vrz";
+    };
+  }
+]
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31175f3372ea..50b6ad741690 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13701,6 +13701,8 @@ with pkgs;
 
   das_watchdog = callPackage ../tools/system/das_watchdog { };
 
+  datadog-trace-agent = callPackage ../tools/networking/dd-agent/datadog-trace-agent.nix {};
+
   dbvisualizer = callPackage ../applications/misc/dbvisualizer {};
 
   dd-agent = callPackage ../tools/networking/dd-agent { };
