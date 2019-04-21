From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devpi-server: fix build by forcing use of pytest_3
Date: Sun, 21 Apr 2019 12:21:26 +0000
Message-ID: <59957.patch.192c9c7d8dca@nixpkgs.nixlore.dev>
In-Reply-To: <59957@nixpkgs.nixlore.dev>
References: <59957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59957/commits/192c9c7d8dca7ba26a7e019ee12abe92ba3742e5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpi-server/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index f3ade82e52e8..afb60ca7976d 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -12,7 +12,16 @@ pythonPackages.buildPythonApplication rec {
 
   propagatedBuildInputs = with pythonPackages;
     [ devpi-common execnet itsdangerous pluggy waitress pyramid passlib ];
-  checkInputs = with pythonPackages; [ nginx webtest pytest beautifulsoup4 pytest-timeout mock pyyaml ];
+
+  checkInputs = with pythonPackages; [
+    nginx
+    webtest
+    beautifulsoup4
+    mock
+    pyyaml
+    pytest_3
+    (pytest-timeout.overrideAttrs (oldAttrs: oldAttrs // { pytest = pytest_3; }))
+  ];
   preCheck = ''
     # These tests pass with pytest 3.3.2 but not with pytest 3.4.0.
     sed -i 's/test_basic/noop/' test_devpi_server/test_log.py
