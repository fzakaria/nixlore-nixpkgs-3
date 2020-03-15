From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] onionbalance: init at 0.2.0
Date: Sun, 15 Mar 2020 07:41:26 +0000
Message-ID: <82638.patch.6e070cb464ee@nixpkgs.nixlore.dev>
In-Reply-To: <82638@nixpkgs.nixlore.dev>
References: <82638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82638/commits/6e070cb464eeb7aeeed2578d748c86116810bb7f
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/onionbalance/default.nix | 28 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/security/onionbalance/default.nix

diff --git a/pkgs/tools/security/onionbalance/default.nix b/pkgs/tools/security/onionbalance/default.nix
new file mode 100644
index 000000000000..8f0ae42986b4
--- /dev/null
+++ b/pkgs/tools/security/onionbalance/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchFromGitHub, buildPythonApplication
+, setuptools, setproctitle, stem, future, pyyaml, cryptography, pycrypto
+, pexpect, mock, pytest, pytest-mock, tox
+}:
+
+buildPythonApplication rec {
+  pname = "onionbalance";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "asn-d6";
+    repo = "onionbalance";
+    rev =  version;
+    sha256 = "0v2rrc7y6blxvsxg04yqn81sjwymi09wwm7mdgmh53zc0ryh9zv6";
+  };
+
+  propagatedBuildInputs = [ setuptools setproctitle stem pyyaml cryptography pycrypto future ];
+
+  checkInputs = [ pexpect mock pytest pytest-mock tox ];
+
+  meta = with lib; {
+    description = "OnionBalance provides load-balancing and redundancy for Tor hidden services";
+    homepage = "https://onionbalance.readthedocs.org/";
+    maintainers = with maintainers; [ colemickens ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de6cd4fb7556..7046f4215f82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7177,6 +7177,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
+  onionbalance = python3Packages.callPackage ../tools/security/onionbalance {};
+
   tor = callPackage ../tools/security/tor {
     # remove this, when libevent's openssl is upgraded to 1_1_0 or newer.
     libevent = libevent.override {
