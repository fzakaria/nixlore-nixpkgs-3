From: "jzellner" <jeffz@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add package for go tool stringer
Date: Tue, 02 Jun 2015 21:57:32 +0000
Message-ID: <8140.patch.8287ba882251@nixpkgs.nixlore.dev>
In-Reply-To: <8140@nixpkgs.nixlore.dev>
References: <8140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8140/commits/8287ba8822515356724bbe0e5acbeca8f3f82e56
X-GitHub-Login: sofuture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/stringer/default.nix | 29 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/stringer/default.nix

diff --git a/pkgs/development/tools/stringer/default.nix b/pkgs/development/tools/stringer/default.nix
new file mode 100644
index 000000000000..02eabba34bb8
--- /dev/null
+++ b/pkgs/development/tools/stringer/default.nix
@@ -0,0 +1,29 @@
+{ lib, goPackages, fetchFromGitHub }:
+
+with goPackages;
+
+buildGoPackage rec {
+  rev = "27e692e6ec36d8f48be794f32553e1400c70dbf2";
+  version = "git-2015-06-02";
+  name = "stringer-${version}";
+  goPackagePath = "golang.org/x/tools";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "golang";
+    repo = "tools";
+    sha256 = "0pk2yzn6glrj5fw57b2hsw4np34vns22d1lssha1vay6x39ykh8j";
+  };
+
+  subPackages = [ "cmd/stringer" ];
+
+  dontInstallSrc = true;
+
+  meta = with lib; {
+    description = "Stringer is a tool for go to automate integer constant string methods";
+    homepage = https://godoc.org/golang.org/x/tools/cmd/stringer;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ jzellner ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be12bcfe5248..e399df44cdec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9933,6 +9933,8 @@ let
 
   statifier = callPackage ../os-specific/linux/statifier { };
 
+  stringer = callPackage ../development/tools/stringer { };
+
   spl = callPackage ../os-specific/linux/spl {
     configFile = "user";
   };
