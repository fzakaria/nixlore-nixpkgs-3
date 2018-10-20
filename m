From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] weblate: init at 3.2.1
Date: Sat, 20 Oct 2018 00:11:00 +0000
Message-ID: <48726.patch.8dbef13d8b79@nixpkgs.nixlore.dev>
In-Reply-To: <48726@nixpkgs.nixlore.dev>
References: <48726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48726/commits/8dbef13d8b79615bf565602eccb77cdbe268c6a9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/weblate/default.nix | 60 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/servers/web-apps/weblate/default.nix

diff --git a/pkgs/servers/web-apps/weblate/default.nix b/pkgs/servers/web-apps/weblate/default.nix
new file mode 100644
index 000000000000..aae44cb3d6fb
--- /dev/null
+++ b/pkgs/servers/web-apps/weblate/default.nix
@@ -0,0 +1,60 @@
+{ stdenv, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "Weblate";
+  version = "3.2.1";
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    sha256 = "0xm2vpfvdyxivjlc222fnm0xq5f9fm6nhmyimdxsqlmr9i6zfvlv";
+  };
+
+  # https://docs.weblate.org/en/latest/admin/install.html#install
+  propagatedBuildInputs = with python3.pkgs; [
+    django
+    celery
+    celery-batches
+    siphashc
+    translate-toolkit
+    six
+    filelock
+    social-auth-core
+    social-auth-app-django
+    django_appconf
+    whoosh
+    pillow
+    lxml
+    defusedxml
+    dateutil
+    django_compressor
+    django-crispy-forms
+    djangorestframework
+    user-agents
+    pyuca
+    Babel
+    phply
+    pytz
+    python-bidi
+    akismet
+    pyyaml
+    jellyfish
+    openpyxl
+    zeep
+    psycopg2
+  ];
+
+  checkInputs = with python3.pkgs; [
+    httpretty
+    selenium
+    boto3
+  ];
+
+  doCheck = false; # tests not included on PyPI (https://github.com/WeblateOrg/weblate/issues/2334)
+
+  meta = with stdenv.lib; {
+    description = "Web based translation tool with tight version control integration";
+    homepage = https://weblate.org/;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e407c9dc44e7..d1f5bf529fe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12916,6 +12916,8 @@ in
     enableIntrospection = false;
   };
 
+  weblate = callPackage ../servers/web-apps/weblate { };
+
   websocketpp = callPackage ../development/libraries/websocket++ { };
 
   webrtc-audio-processing = callPackage ../development/libraries/webrtc-audio-processing { };
