From: "Matthew O'Gorman" <mog@rldn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localstack: init at 0.9.6
Date: Mon, 15 Jul 2019 04:20:19 +0000
Message-ID: <64760.patch.bfa982783c28@nixpkgs.nixlore.dev>
In-Reply-To: <64760@nixpkgs.nixlore.dev>
References: <64760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64760/commits/bfa982783c2880d08a8b1b1b03faba0c8f89f635
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/airspeed/default.nix       | 22 ++++++
 .../python-modules/awscli/default.nix         | 74 +++++++++++++++++++
 .../python-modules/flake8-quotes/default.nix  | 22 ++++++
 .../localstack-client/default.nix             | 22 ++++++
 .../python-modules/localstack-ext/default.nix | 27 +++++++
 .../python-modules/localstack/default.nix     | 71 ++++++++++++++++++
 .../python-modules/moto-ext/default.nix       | 39 ++++++++++
 .../python-modules/pyminifier/default.nix     | 22 ++++++
 .../python-coveralls/default.nix              | 22 ++++++
 .../python-jose-ext/default.nix               | 26 +++++++
 .../python-modules/srp-ext/default.nix        | 22 ++++++
 .../subprocess32-ext/default.nix              | 22 ++++++
 .../python-modules/warrant-ext/default.nix    | 22 ++++++
 .../python-modules/yappi/default.nix          | 22 ++++++
 pkgs/top-level/python-packages.nix            | 28 +++++++
 15 files changed, 463 insertions(+)
 create mode 100644 pkgs/development/python-modules/airspeed/default.nix
 create mode 100644 pkgs/development/python-modules/awscli/default.nix
 create mode 100644 pkgs/development/python-modules/flake8-quotes/default.nix
 create mode 100644 pkgs/development/python-modules/localstack-client/default.nix
 create mode 100644 pkgs/development/python-modules/localstack-ext/default.nix
 create mode 100644 pkgs/development/python-modules/localstack/default.nix
 create mode 100644 pkgs/development/python-modules/moto-ext/default.nix
 create mode 100644 pkgs/development/python-modules/pyminifier/default.nix
 create mode 100644 pkgs/development/python-modules/python-coveralls/default.nix
 create mode 100644 pkgs/development/python-modules/python-jose-ext/default.nix
 create mode 100644 pkgs/development/python-modules/srp-ext/default.nix
 create mode 100644 pkgs/development/python-modules/subprocess32-ext/default.nix
 create mode 100644 pkgs/development/python-modules/warrant-ext/default.nix
 create mode 100644 pkgs/development/python-modules/yappi/default.nix

diff --git a/pkgs/development/python-modules/airspeed/default.nix b/pkgs/development/python-modules/airspeed/default.nix
new file mode 100644
index 000000000000..943ee42b0279
--- /dev/null
+++ b/pkgs/development/python-modules/airspeed/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage, six, cachetools }:
+
+buildPythonPackage rec {
+  pname = "airspeed";
+  version = "0.5.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0jh5dpvh9rrybbk09f6vy8fnz9689qipjdz1zpvd34cd1ks9wvxa";
+  };
+
+  buildInputs = [ six cachetools ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/purcell/airspeed/;
+    description = "python templating engine with compatibility iwth velocity";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/awscli/default.nix b/pkgs/development/python-modules/awscli/default.nix
new file mode 100644
index 000000000000..34f0fa1ebc8c
--- /dev/null
+++ b/pkgs/development/python-modules/awscli/default.nix
@@ -0,0 +1,74 @@
+{ lib
+, python
+, groff
+, less
+}:
+
+let
+  py = python.override {
+    packageOverrides = self: super: {
+      rsa = super.rsa.overridePythonAttrs (oldAttrs: rec {
+        version = "3.4.2";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "25df4e10c263fb88b5ace923dd84bf9aa7f5019687b5e55382ffcdb8bede9db5";
+        };
+      });
+      colorama = super.colorama.overridePythonAttrs (oldAttrs: rec {
+        version = "0.3.9";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "48eb22f4f8461b1df5734a074b57042430fb06e1d61bd1e11b078c0fe6d7a1f1";
+        };
+      });
+      pyyaml = super.pyyaml.overridePythonAttrs (oldAttrs: rec {
+        version = "3.13";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "3ef3092145e9b70e3ddd2c7ad59bdd0252a94dfe3949721633e41344de00a6bf";
+        };
+      });
+    };
+  };
+
+in py.pkgs.buildPythonPackage rec {
+  pname = "awscli";
+  version = "1.16.170"; # N.B: if you change this, change botocore to a matching version too
+
+  src = py.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "12kh62imdfy8whvqzdrmdq4zw70gj1g3smqldf4lqpjfzss7cy92";
+  };
+
+  # No tests included
+  doCheck = false;
+
+  propagatedBuildInputs = with py.pkgs; [
+    botocore
+    bcdoc
+    s3transfer
+    six
+    colorama
+    docutils
+    rsa
+    pyyaml
+    groff
+    less
+  ];
+
+  postInstall = ''
+    mkdir -p $out/etc/bash_completion.d
+    echo "complete -C $out/bin/aws_completer aws" > $out/etc/bash_completion.d/awscli
+    mkdir -p $out/share/zsh/site-functions
+    mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
+    rm $out/bin/aws.cmd
+  '';
+
+  meta = with lib; {
+    homepage = https://aws.amazon.com/cli/;
+    description = "Unified tool to manage your AWS services";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ muflax ];
+  };
+}
+
diff --git a/pkgs/development/python-modules/flake8-quotes/default.nix b/pkgs/development/python-modules/flake8-quotes/default.nix
new file mode 100644
index 000000000000..1791daeb774c
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-quotes/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage, flake8 }:
+
+buildPythonPackage rec {
+  pname = "flake8-quotes";
+  version = "2.0.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0f10q2580bzxmr0lic42q32qbyf3aq42di91wyl04hrd8xmszj8h";
+  };
+
+  buildInputs = [ flake8 ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = http://github.com/zheller/flake8-quotes/;
+    description = "flake8 lint for quotes";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/localstack-client/default.nix b/pkgs/development/python-modules/localstack-client/default.nix
new file mode 100644
index 000000000000..56598b2df5b8
--- /dev/null
+++ b/pkgs/development/python-modules/localstack-client/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage, boto3 }:
+
+buildPythonPackage rec {
+  pname = "localstack-client";
+  version = "0.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "120iyayqz6r9ahdr2gd7h7kyzlw4n8fjr63h95gqm5p46vjpf80w";
+  };
+
+  buildInputs = [ boto3 ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/localstack/localstack-python-client;
+    description = "python client for localstack";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
new file mode 100644
index 000000000000..2c78fdb40384
--- /dev/null
+++ b/pkgs/development/python-modules/localstack-ext/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchPypi, buildPythonPackage, warrant-ext, dnslib, pyaes, srp-ext, pyminifier, boto3, python-jose-ext, mock, requests, envs, future, pycryptodomex, ecdsa }:
+
+buildPythonPackage rec {
+  pname = "localstack-ext";
+  version = "0.9.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "10n220n6d2gqvxf0jhvdrw2d5jkkwxvp6qfalgs1zqzxad22mmwl";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt --replace "dnslib==0.9.7" "dnslib==0.9.10"
+    substituteInPlace requirements.txt --replace "pyaes==1.6.0" "pyaes==1.6.1"
+  '';
+
+  buildInputs = [ warrant-ext dnslib pyaes srp-ext pyminifier boto3 python-jose-ext mock requests envs future pycryptodomex ecdsa ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/localstack/localstack;
+    description = "extensions for localstack";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/localstack/default.nix b/pkgs/development/python-modules/localstack/default.nix
new file mode 100644
index 000000000000..6de9488a2462
--- /dev/null
+++ b/pkgs/development/python-modules/localstack/default.nix
@@ -0,0 +1,71 @@
+{ stdenv, python }:
+
+
+let
+  py = python.override {
+    packageOverrides = self: super: {
+      elasticsearch = super.elasticsearch.overridePythonAttrs (oldAttrs: rec {
+        version = "6.4.0";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "1bar2as905c1632xkbmm9rz95clwhxz5qsd5lysh9wc3w9gb2npv";
+        };
+      });
+
+      flask-swagger = super.flask-swagger.overridePythonAttrs (oldAttrs: rec {
+        version = "0.2.12";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "09pk8vdza31c4whmi54ciby3kqr38ih7g4g48r3ig4w143zmzrf0";
+        };
+      });
+
+      psutil = super.psutil.overridePythonAttrs (oldAttrs: rec {
+        version = "5.4.8";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "1hyna338sml2cl1mfb2gs89np18z27mvyhmq4ifh22x07n7mq9kf";
+        };
+      });
+
+      rsa = super.rsa.overridePythonAttrs (oldAttrs: rec {
+        version = "3.4.2";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "25df4e10c263fb88b5ace923dd84bf9aa7f5019687b5e55382ffcdb8bede9db5";
+        };
+      });
+      pyyaml = super.pyyaml.overridePythonAttrs (oldAttrs: rec {
+        version = "3.13";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "3ef3092145e9b70e3ddd2c7ad59bdd0252a94dfe3949721633e41344de00a6bf";
+        };
+      });
+    };
+  };
+in py.pkgs.buildPythonPackage rec {
+version = "0.9.6";
+  pname = "localstack";
+  src = py.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "0b207klhad4qnfy0g0ym89gqbw6gvsjgjwkirfdd1jyr69v734r1";
+  };
+
+  patchPhase = ''
+    substituteInPlace requirements.txt --replace "flask-cors==3.0.3" "flask-cors==3.0.8"
+    substituteInPlace requirements.txt --replace "flask==1.0.2" "flask==1.0.3"
+    substituteInPlace requirements.txt --replace "pyopenssl==17.5.0" "pyopenssl==19.0.0"
+    substituteInPlace requirements.txt --replace "airspeed==0.5.10" "airspeed==0.5.11"
+  '';
+
+  propagatedBuildInputs = with py.pkgs; [ boto botocore boto3 psutil flake8 flask-cors xmltodict flake8-quotes flask jsonpath_rw pyopenssl amazon_kclpy moto-ext localstack-ext requests-aws4auth docopt pyyaml localstack-client airspeed awscli flask-swagger pympler coverage python-coveralls yappi elasticsearch nose subprocess32-ext responses docker python-jose pytz cfn-lint aws-xray-sdk jsondiff cachetools dnslib warrant-ext pyaes srp-ext pyminifier python-jose-ext envs pycryptodomex ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://localstack.cloud;
+    description = "Local AWS cloud stack";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/moto-ext/default.nix b/pkgs/development/python-modules/moto-ext/default.nix
new file mode 100644
index 000000000000..bf67f190632a
--- /dev/null
+++ b/pkgs/development/python-modules/moto-ext/default.nix
@@ -0,0 +1,39 @@
+{ pkgs
+, buildPythonPackage
+, fetchPypi
+, boto3
+, xmltodict
+, mock
+, werkzeug
+, jinja2
+, responses
+, docker
+, pyaml
+, python-jose
+, pytz
+, cfn-lint
+, aws-xray-sdk
+, jsondiff
+, boto
+}:
+
+buildPythonPackage rec {
+  pname = "moto-ext";
+  version = "1.3.7.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1gvbni0a3s2m7vjjn7zvbzl4v7cnwp9jcw7pk39fldsznzdi9b0s";
+  };
+
+  buildInputs = [ boto3 xmltodict mock werkzeug jinja2 responses docker pyaml python-jose pytz cfn-lint aws-xray-sdk jsondiff boto ];
+
+  doCheck = false;
+
+  meta = with pkgs.lib; {
+    homepage =https://github.com/spulec/moto;
+    license = licenses.asl20;
+    description = "Python tests to easily mock the boto library";
+    maintainers = [ maintainers.mog ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyminifier/default.nix b/pkgs/development/python-modules/pyminifier/default.nix
new file mode 100644
index 000000000000..62baefdd91a2
--- /dev/null
+++ b/pkgs/development/python-modules/pyminifier/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "pyminifier";
+  version = "2.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xv7ahlb6bdbpwvsy1cyckl5lmf9if134nw2k290x0q1x67n34p1";
+  };
+
+  buildInputs = [ ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/liftoff/pyminifier; 
+    description = "python code minifier";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/python-coveralls/default.nix b/pkgs/development/python-modules/python-coveralls/default.nix
new file mode 100644
index 000000000000..a73c6f0faafb
--- /dev/null
+++ b/pkgs/development/python-modules/python-coveralls/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage, requests, pyyaml, coverage }:
+
+buildPythonPackage rec {
+  pname = "python-coveralls";
+  version = "2.9.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0q73x2hccyhlviswv1q0il3d1dprfb4pl7l3kdpi72rh95ccba1q";
+  };
+
+  buildInputs = [ requests pyyaml coverage ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = http://github.com/z4r/python-coveralls;
+    description = "python interface to coveralls.io api";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/python-jose-ext/default.nix b/pkgs/development/python-modules/python-jose-ext/default.nix
new file mode 100644
index 000000000000..24de3d57e1e3
--- /dev/null
+++ b/pkgs/development/python-modules/python-jose-ext/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchPypi, buildPythonPackage, six, future, pycryptodomex, ecdsa }:
+
+buildPythonPackage rec {
+  pname = "python-jose-ext";
+  version = "1.3.2.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "135b62sv00qj3fjgs5ji4r5pl1frrza8bls2q4gkz0bxsrgkigda";
+  };
+
+  patchPhase = ''
+    substituteInPlace setup.py --replace "pycryptodomex ==3.4.9" "pycryptodomex >=3.4.9"
+  '';
+
+  buildInputs = [ six future pycryptodomex ecdsa ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/mpdavis/python-jose;
+    description = "extensions for jose";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/srp-ext/default.nix b/pkgs/development/python-modules/srp-ext/default.nix
new file mode 100644
index 000000000000..24921b7766c9
--- /dev/null
+++ b/pkgs/development/python-modules/srp-ext/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage, six, openssl }:
+
+buildPythonPackage rec {
+  pname = "srp-ext";
+  version = "1.0.7.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06r1s1fq1phx41k740dkdgjda695zy6yd55v0dw1kmrb4vvazh1l";
+  };
+
+  buildInputs = [ six openssl ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/capless/warrant;
+    description = "secure remote password";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/subprocess32-ext/default.nix b/pkgs/development/python-modules/subprocess32-ext/default.nix
new file mode 100644
index 000000000000..dab6b47a7b84
--- /dev/null
+++ b/pkgs/development/python-modules/subprocess32-ext/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "subprocess32-ext";
+  version = "3.2.8.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "06rp8w5a7b1xp8v8ga79ymxb00qfh8h936rk022bn1lpxy0gmjpj";
+  };
+
+  buildInputs = [ ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/google/python-subprocess32;
+    description = "backport of subprocess model";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.psf;
+  };
+}
diff --git a/pkgs/development/python-modules/warrant-ext/default.nix b/pkgs/development/python-modules/warrant-ext/default.nix
new file mode 100644
index 000000000000..ddad90b59c47
--- /dev/null
+++ b/pkgs/development/python-modules/warrant-ext/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage, boto3, python-jose-ext, mock, requests, envs, future, pycryptodomex, ecdsa }:
+
+buildPythonPackage rec {
+  pname = "warrant-ext";
+  version = "0.6.1.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0vhadzicx87ny2alavg0a5yimc4hdwrxqaj1mha0wjjy8f0jkz65";
+  };
+
+  buildInputs = [ boto3 python-jose-ext mock requests envs future pycryptodomex ecdsa ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/capless/warrant;
+    description = "extensions for warrant";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/yappi/default.nix b/pkgs/development/python-modules/yappi/default.nix
new file mode 100644
index 000000000000..dc61f564910f
--- /dev/null
+++ b/pkgs/development/python-modules/yappi/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "yappi";
+  version = "1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1gs48c5sy771lsjhca3m4j8ljc6yhk5qnim3n5idnlaxa4ql30bz";
+  };
+
+  buildInputs = [ ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = https://github.com/sumerc/yappi;
+    description = "yet another python profiler";
+    maintainers = with lib.maintainers; [ mog ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b68624dedec9..fd843c3549a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1028,8 +1028,12 @@ in {
 
   addic7ed-cli = callPackage ../development/python-modules/addic7ed-cli { };
 
+  airspeed = callPackage ../development/python-modules/airspeed { };
+
   altair = callPackage ../development/python-modules/altair { };
 
+  awscli = callPackage ../development/python-modules/awscli { };
+
   vega = callPackage ../development/python-modules/vega { };
 
   accupy = callPackage ../development/python-modules/accupy { };
@@ -1710,6 +1714,8 @@ in {
 
   python-jose = callPackage ../development/python-modules/python-jose {};
 
+  python-jose-ext = callPackage ../development/python-modules/python-jose-ext {};
+
   python-json-logger = callPackage ../development/python-modules/python-json-logger { };
 
   python-ly = callPackage ../development/python-modules/python-ly {};
@@ -2221,6 +2227,12 @@ in {
 
   lightning = callPackage ../development/python-modules/lightning { };
 
+  localstack = callPackage ../development/python-modules/localstack { };
+
+  localstack-client = callPackage ../development/python-modules/localstack-client { };
+
+  localstack-ext = callPackage ../development/python-modules/localstack-ext { };
+
   jupyter = callPackage ../development/python-modules/jupyter { };
 
   jupyter_console = if pythonOlder "3.5" then
@@ -2423,6 +2435,8 @@ in {
 
   python-ctags3 = callPackage ../development/python-modules/python-ctags3 { };
 
+  python-coveralls = callPackage ../development/python-modules/python-coveralls { };
+
   junos-eznc = callPackage ../development/python-modules/junos-eznc {};
 
   raven = callPackage ../development/python-modules/raven { };
@@ -2726,6 +2740,8 @@ in {
 
   flake8-import-order = callPackage ../development/python-modules/flake8-import-order { };
 
+  flake8-quotes = callPackage ../development/python-modules/flake8-quotes { };
+
   flaky = callPackage ../development/python-modules/flaky { };
 
   flask = callPackage ../development/python-modules/flask { };
@@ -3445,6 +3461,8 @@ in {
 
   moto = callPackage ../development/python-modules/moto {};
 
+  moto-ext = callPackage ../development/python-modules/moto-ext {};
+
   mox = callPackage ../development/python-modules/mox { };
 
   mozsvc = callPackage ../development/python-modules/mozsvc { };
@@ -4164,6 +4182,8 @@ in {
 
   pymaging_png = callPackage ../development/python-modules/pymaging_png { };
 
+  pyminifier = callPackage ../development/python-modules/pyminifier { };
+
   pyPdf = callPackage ../development/python-modules/pypdf { };
 
   pypdf2 = callPackage ../development/python-modules/pypdf2 { };
@@ -4500,6 +4520,8 @@ in {
 
   guzzle_sphinx_theme = callPackage ../development/python-modules/guzzle_sphinx_theme { };
 
+  subprocess32-ext = callPackage ../development/python-modules/subprocess32-ext { };
+
   sphinx-testing = callPackage ../development/python-modules/sphinx-testing { };
 
   sphinxcontrib-bibtex = callPackage ../development/python-modules/sphinxcontrib-bibtex {};
@@ -4674,6 +4696,8 @@ in {
 
   xxhash = callPackage ../development/python-modules/xxhash { };
 
+  yappi = callPackage ../development/python-modules/yappi {};
+
   youtube-dl = callPackage ../tools/misc/youtube-dl {};
 
   youtube-dl-light = callPackage ../tools/misc/youtube-dl {
@@ -4743,6 +4767,8 @@ in {
 
   slowaes = callPackage ../development/python-modules/slowaes { };
 
+  srp-ext = callPackage ../development/python-modules/srp-ext { };
+
   sqlite3dbm = callPackage ../development/python-modules/sqlite3dbm { };
 
   sqlobject = callPackage ../development/python-modules/sqlobject { };
@@ -5641,6 +5667,8 @@ in {
 
   warrant = callPackage ../development/python-modules/warrant { };
 
+  warrant-ext = callPackage ../development/python-modules/warrant-ext { };
+
   textacy = callPackage ../development/python-modules/textacy { };
 
   tld = callPackage ../development/python-modules/tld { };
