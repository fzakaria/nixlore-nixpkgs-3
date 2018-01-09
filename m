From: "Felix Breidenstein" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] home-assistant: init at 0.60.1
Date: Tue, 09 Jan 2018 22:31:21 +0000
Message-ID: <33675.patch.be48259c1070@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675/commits/be48259c1070bbb565314cc206ccc4b68b36ffb5
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are currently disabled due to many errors. There are also pending
commits on the 'dev' branch which fixes some tests.
Also home-assistant installs more dependencies dynamically on every start
via pip. This still needs to be fixed.
---
 pkgs/servers/home-assistant/default.nix | 38 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/default.nix

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
new file mode 100644
index 000000000000..8687696a3797
--- /dev/null
+++ b/pkgs/servers/home-assistant/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub, fetchurl, python3Packages, git, nmap }:
+
+python3Packages.buildPythonApplication rec {
+  name = "${pname}-${version}";
+  version = "0.60.1";
+  pname = "homeassistant";
+
+  src = fetchFromGitHub {
+    owner = "home-assistant";
+    repo = "home-assistant";
+    rev = version;
+    sha256 = "164a87dh4zxw1a5nmlgwjc1nls0d4jjhdy5pzz43pgnwhhflbph3";
+  };
+
+  patchPhase = ''
+	sed -i 's/yarl==/yarl>=/' setup.py
+	sed -i 's/aiohttp==/aiohttp>=/' setup.py
+  '';
+
+  propagatedBuildInputs = with python3Packages; [ astral certifi netifaces pip vincenty webcolors pyyaml yarl
+                                                  aiohttp-cors voluptuous async-timeout requests aiohttp jinja2
+                                                  pytz chardet setuptools_scm typing git nmap ];
+
+
+ #checkInputs = [ python3Packages.pytest python3Packages.sqlalchemy ];
+ # Disable tests for now due to many failing checks caused by network and fs access
+ doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://home-assistant.io/;
+    description = "An open-source home automation platform running on Python 3";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ f-breidenstein ];
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a25521ce5375..a0fbb8d8ce40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11851,6 +11851,8 @@ with pkgs;
 
   hbase = callPackage ../servers/hbase {};
 
+  home-assistant = callPackage ../servers/home-assistant { };
+
   hiawatha = callPackage ../servers/http/hiawatha {};
 
   ircdHybrid = callPackage ../servers/irc/ircd-hybrid { };
