From: "Michael Lieberman" <mlieberman85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-kafka: init at 0.9.4
Date: Thu, 18 May 2017 00:45:53 +0000
Message-ID: <25879.patch.d0d30df44685@nixpkgs.nixlore.dev>
In-Reply-To: <25879@nixpkgs.nixlore.dev>
References: <25879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25879/commits/d0d30df4468507fcd87321ffa1b06257c8dfb098
X-GitHub-Login: mlieberman85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled tests for python 3 since the 0.9.4 release has failing tests
when run under python 3.
---
 .../confluent-kafka/default.nix               | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/confluent-kafka/default.nix

diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
new file mode 100644
index 000000000000..bd5d8b7dca64
--- /dev/null
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k, rdkafka, requests, avro3k, avro}:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  version = "0.9.4";
+  pname = "confluent-kafka";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1v8apw9f8l01ql42jg1sfqv41yxvcbxn1a3ar01y0ni428swq6wk";
+  };
+
+  buildInputs = [ rdkafka requests ] ++ (if isPy3k then [ avro3k ] else [ avro ]) ;
+
+  # Tests fail for python3 under this pypi release
+  doCheck = if isPy3k then false else true;
+
+  meta = with stdenv.lib; {
+    description = "Confluent's Apache Kafka client for Python";
+    homepage = "https://github.com/confluentinc/confluent-kafka-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mlieberman85 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1516ccaa94f5..f604081536ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4071,6 +4071,8 @@ in {
     };
   };
 
+  confluent-kafka = callPackage ../development/python-modules/confluent-kafka {};
+
 
   construct = buildPythonPackage rec {
     name = "construct-${version}";
