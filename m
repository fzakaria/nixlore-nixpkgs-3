From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] pythonPackages.fakeredis: init at 0.16.0
Date: Tue, 25 Dec 2018 07:05:23 +0000
Message-ID: <52814.patch.ca1a76260556@nixpkgs.nixlore.dev>
In-Reply-To: <52814@nixpkgs.nixlore.dev>
References: <52814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52814/commits/ca1a762605564e18362d88ec816e08413137f70e
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fakeredis/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/fakeredis/default.nix

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
new file mode 100644
index 000000000000..5be787f2d304
--- /dev/null
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, lupa
+, pytest
+, redis
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "fakeredis";
+  version = "0.16.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "005gnzj8lffz6hv5ii980gv8ffsiilqijdifyrz7lnms0c1852ms";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py --replace "redis<3" "redis"
+  '';
+
+  propagatedBuildInputs = [ lupa redis ];
+
+  checkInputs = [ pytest nose ];
+
+  # test_pubsub_run_in_thread sometimes fails with
+  # `RuntimeError: dictionary changed size during iteration`
+  # https://github.com/jamesls/fakeredis/issues/230
+  #
+  # test_pipeline_as_context_manager fails with redis-py 3
+  # `AttributeError: module 'redis.client' has no attribute 'BasePipeline'`
+  checkPhase = ''
+    py.test -v -k "not test_pubsub_run_in_thread and not test_pipeline_as_context_manager"
+  '';
+
+  meta = with lib; {
+    description = "Fake implementation of redis API (redis-py) for testing purposes";
+    homepage = https://github.com/jamesls/fakeredis;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ivan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eeb5886a634a..136e1f93f724 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1771,6 +1771,8 @@ in {
 
   faker = callPackage ../development/python-modules/faker { };
 
+  fakeredis = callPackage ../development/python-modules/fakeredis { };
+
   fake_factory = callPackage ../development/python-modules/fake_factory { };
 
   factory_boy = callPackage ../development/python-modules/factory_boy { };
