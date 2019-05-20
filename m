From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] sylkserver: init at 5.5.0
Date: Mon, 20 May 2019 17:00:37 +0000
Message-ID: <61756.patch.554a0b8941ac@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756/commits/554a0b8941ac4511ea1e607739cd47cbd43bb551
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/sylkserver/default.nix | 39 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/servers/sip/sylkserver/default.nix

diff --git a/pkgs/servers/sip/sylkserver/default.nix b/pkgs/servers/sip/sylkserver/default.nix
new file mode 100644
index 000000000000..ed2e8ab1f076
--- /dev/null
+++ b/pkgs/servers/sip/sylkserver/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchFromGitHub, python2, python2Packages }:
+
+python2Packages.buildPythonApplication rec {
+  pname = "sylkserver";
+  version = "5.5.0";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "sylkserver";
+    rev = "release-${version}";
+    hash = "sha256-8ngqq5zxWdjFaNts/rQkC4uuc/k0umBnFwLHm/dPajo=";
+  };
+
+  propagatedBuildInputs = with python2Packages; [
+    application
+    autobahn
+    eventlib
+    klein
+    lxml
+    pyopenssl
+    service-identity
+    sipsimple
+    twisted
+    typing
+  ];
+
+  meta = with stdenv.lib; {
+    description = "SIP/WebRTC Application Server";
+    longDescription = ''
+      Extensible real-time-communications application server SylkServer is a
+      SIP applications server that provides applications like echo, playback
+      and conference, as well as act as a gateway between SIP and IRC, XMPP
+      and WEBRTC.
+    '';
+    homepage = "http://sylkserver.com";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ zimbatm ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e1244f84bac..d94d2a2690ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14499,6 +14499,8 @@ in
 
   svxlink = libsForQt5.callPackage ../applications/radio/svxlink { };
 
+  sylkserver = callPackage ../servers/sip/sylkserver { };
+
   swiftclient = python3.pkgs.callPackage ../tools/admin/swiftclient { };
 
   sword = callPackage ../development/libraries/sword { };
