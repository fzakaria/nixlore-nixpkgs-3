From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.authres: init at 1.1.0
Date: Wed, 14 Feb 2018 21:54:06 +0000
Message-ID: <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
In-Reply-To: <34980@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980/commits/b8b204f11ec20cf899a999c6943a35ec4e9b9edd
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/authres/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/authres/default.nix

diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
new file mode 100644
index 000000000000..44843f48408f
--- /dev/null
+++ b/pkgs/development/python-modules/authres/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchPypi, openssl, makeWrapper, buildPythonPackage
+, pytest, dnspython, pynacl, python }:
+
+buildPythonPackage rec {
+  pname = "authres";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1mcllhrwr23hwa2jn3m15k29ks1205ymwafjzchh8ma664hnzv6v";
+  };
+
+  checkPhase = ''
+    # run doctests
+    ${python.interpreter} -m authres
+  '';
+
+  meta = with stdenv.lib; {
+    description = "RFC 5451/7001/7601 Authentication-Results Headers generation and parsing";
+    longDescription = ''
+      Python module that implements various (proposed) internet standards around email:
+
+      RFC 5617 DKIM/ADSP
+      RFC 6008 DKIM signature identification (header.b)
+      RFC 6212 Vouch By Reference (VBR)
+      RFC 6577 Sender Policy Framework (SPF)
+      RFC 7281 Authentication-Results Registration for S/MIME
+      RFC 7293 The Require-Recipient-Valid-Since Header Field
+      RFC 7489 Domain-based Message Authentication, Reporting, and Conformance (DMARC)
+      Authenticated Recieved Chain (ARC) (draft-ietf-dmarc-arc-protocol-08)
+'';
+    homepage = https://launchpad.net/authentication-results-python;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ leenaars ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5608cd85ef26..c3133634d443 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -181,6 +181,8 @@ in {
 
   # packages defined elsewhere
 
+  authres = callPackage ../development/python-modules/authres {};
+
   backports_csv = callPackage ../development/python-modules/backports_csv {};
 
   bap = callPackage ../development/python-modules/bap {
