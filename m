From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] electrum-server: init at 2016-10-10
Date: Thu, 24 Nov 2016 12:38:45 +0000
Message-ID: <20688.patch.fb71d5629d9e@nixpkgs.nixlore.dev>
In-Reply-To: <20688@nixpkgs.nixlore.dev>
References: <20688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20688/commits/fb71d5629d9e255117d32760e9d90b274ce99c58
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/server.nix | 28 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/electrum/server.nix

diff --git a/pkgs/applications/misc/electrum/server.nix b/pkgs/applications/misc/electrum/server.nix
new file mode 100644
index 000000000000..e5dfa8648109
--- /dev/null
+++ b/pkgs/applications/misc/electrum/server.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, pythonPackages }:
+
+pythonPackages.buildPythonApplication rec {
+  name = "electrum-server-${version}";
+  version = "2016-10-10";
+
+  src = fetchFromGitHub {
+    owner = "spesmilo";
+    repo = "electrum-server";
+    rev = "c46e6daae4f257b2b28a362933c091d0b3ef9f43";
+    sha256 = "0n89m6brzpx0ys2cc5w0igpw1d6548f27qzgn70paijvcc37gfg7";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
+    irc jsonrpclib plyvel
+  ];
+
+  postPatch = ''
+    sed -i 's/, *<=14.0//g' setup.py
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Electrum server";
+    homepage = https://electrum.org/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ abbradar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65ad74c6ee0b..7506295fdbc2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12572,6 +12572,8 @@ in
 
   electrum = callPackage ../applications/misc/electrum { };
 
+  electrum-server = callPackage ../applications/misc/electrum/server.nix { };
+
   electrum-dash = callPackage ../applications/misc/electrum-dash { };
 
   elinks = callPackage ../applications/networking/browsers/elinks { };
