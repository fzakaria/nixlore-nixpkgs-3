From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.simple-salesforce: init at 0.74.3
Date: Wed, 10 Jul 2019 14:03:42 +0000
Message-ID: <64574.patch.59079e2226b2@nixpkgs.nixlore.dev>
In-Reply-To: <64574@nixpkgs.nixlore.dev>
References: <64574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64574/commits/59079e2226b2fe161c48eac52db1885e621de006
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../simple-salesforce/default.nix             | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/simple-salesforce/default.nix

diff --git a/pkgs/development/python-modules/simple-salesforce/default.nix b/pkgs/development/python-modules/simple-salesforce/default.nix
new file mode 100644
index 000000000000..093730b167b8
--- /dev/null
+++ b/pkgs/development/python-modules/simple-salesforce/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, buildPythonPackage,
+  mock, requests, nose, pytz, responses, pylint }:
+
+buildPythonPackage rec {
+  pname = "simple-salesforce";
+  version = "0.74.3";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1n960xgrnmv20l31nm0im7pb4nfa83bmx4x4clqrh2jkpzq3ric0";
+  };
+
+  checkInputs = [ mock nose pytz responses pylint ];
+
+  postPatch = ''
+    substituteInPlace setup.py --replace "mock==1.0.1" "mock"
+  '';
+
+  propagatedBuildInputs = [ requests ];
+
+  meta = with stdenv.lib; {
+    description = "A basic Salesforce.com REST API client";
+    homepage = "https://github.com/simple-salesforce/simple-salesforce";
+    maintainers = with maintainers; [ mrmebelman ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eaee38ceaeb4..7a9ad3a71385 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2453,6 +2453,8 @@ in {
 
   schema = callPackage ../development/python-modules/schema {};
 
+  simple-salesforce = callPackage ../development/python-modules/simple-salesforce {};
+
   simple-websocket-server = callPackage ../development/python-modules/simple-websocket-server {};
 
   stem = callPackage ../development/python-modules/stem { };
