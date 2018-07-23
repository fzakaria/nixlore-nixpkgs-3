From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: init ephemeral_port_reserve at v1.1.0
Date: Mon, 23 Jul 2018 23:23:57 +0000
Message-ID: <44036.patch.fa5ac501c8f9@nixpkgs.nixlore.dev>
In-Reply-To: <44036@nixpkgs.nixlore.dev>
References: <44036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44036/commits/fa5ac501c8f921b8a4e26dac67f4714f550e50a9
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Casarin <jb55@jb55.com>
---
 .../ephemeral-port-reserve/default.nix           | 16 ++++++++++++++++
 pkgs/top-level/python-packages.nix               |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/ephemeral-port-reserve/default.nix

diff --git a/pkgs/development/python-modules/ephemeral-port-reserve/default.nix b/pkgs/development/python-modules/ephemeral-port-reserve/default.nix
new file mode 100644
index 000000000000..f1e8569b8534
--- /dev/null
+++ b/pkgs/development/python-modules/ephemeral-port-reserve/default.nix
@@ -0,0 +1,16 @@
+{ stdenv, buildPythonPackage, fetchPypi }:
+buildPythonPackage rec {
+  version = "1.1.0";
+  pname = "ephemeral_port_reserve";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "28790de943c1bceaf33e0f29eda3533e91231e42e1da683eabc0ae8e2498d070";
+  };
+
+  meta = with stdenv.lib; {
+    maintainers = with maintainers; [ jb55 ];
+    platforms = platforms.unix;
+    description = "Find an unused port, reliably";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 789a9076772b..636cd914e8ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17872,6 +17872,8 @@ EOF
 
   ephem = callPackage ../development/python-modules/ephem { };
 
+  ephemeral_port_reserve = callPackage ../development/python-modules/ephemeral-port-reserve { };
+
   voluptuous = callPackage ../development/python-modules/voluptuous { };
 
   voluptuous-serialize = callPackage ../development/python-modules/voluptuous-serialize { };
