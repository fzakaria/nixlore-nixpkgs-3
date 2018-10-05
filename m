From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trezor-agent: 0.9.0 -> 0.12.0
Date: Fri, 05 Oct 2018 00:50:39 +0000
Message-ID: <47891.patch.f9b55bc916c4@nixpkgs.nixlore.dev>
In-Reply-To: <47891@nixpkgs.nixlore.dev>
References: <47891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47891/commits/f9b55bc916c4ece08c1bfb583413aef06354f2bf
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trezor-agent now splits agents into different packages.

We move trezor-agent out of python modules into the main package tree,
simply because the "python module" part of trezor-agent is now libagent.
trezor-agent is now simply a few command line binaries for libagent.

ledger-agent, etc. should now be packaged separately.

Signed-off-by: William Casarin <jb55@jb55.com>
---
 pkgs/tools/security/trezor-agent/default.nix | 35 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  5 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/security/trezor-agent/default.nix

diff --git a/pkgs/tools/security/trezor-agent/default.nix b/pkgs/tools/security/trezor-agent/default.nix
new file mode 100644
index 000000000000..e738ac1a9969
--- /dev/null
+++ b/pkgs/tools/security/trezor-agent/default.nix
@@ -0,0 +1,35 @@
+{ buildPythonPackage, qtbase, stdenv, fetchFromGitHub,
+  trezor, libagent, lib, pinentry
+}:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "trezor_agent";
+  version = "0.12.0";
+
+  src = "${fetchFromGitHub {
+    repo = "trezor-agent";
+    owner = "romanz";
+    rev = "7f9aa2b1477aaf411ae5dba382f0e7681d9925c9";
+    sha256 = "1jsijl7ik8q71g1idg182yvqkcg1iggpg6wspj9r2c5hzq2n2qjz";
+  }}/agents/trezor";
+
+  propagatedBuildInputs = [ trezor libagent ];
+
+  postFixup = ''
+    # fix for qt pinentry in non-tty environments such as systemd services
+    wrapProgram $out/bin/trezor-gpg-agent \
+      --set QT_QPA_PLATFORM_PLUGIN_PATH "${qtbase.bin}/lib/qt-*/plugins/platforms/" \
+      --prefix PATH : ${lib.makeBinPath [ pinentry ]}
+
+    wrapProgram $out/bin/trezor-gpg \
+      --prefix PATH : ${lib.makeBinPath [ pinentry ]}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Using Trezor as hardware SSH agent";
+    homepage = https://github.com/romanz/trezor-agent;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ jb55 np ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c41cf93d8972..3ad930dbc3ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6215,6 +6215,11 @@ in
 
   trezord = callPackage ../servers/trezord { };
 
+  trezor-agent = callPackage ../tools/security/trezor-agent {
+    inherit (python3Packages) trezor libagent buildPythonPackage;
+    inherit (qt5) qtbase;
+  };
+
   tthsum = callPackage ../applications/misc/tthsum { };
 
   chaps = callPackage ../tools/security/chaps { };
