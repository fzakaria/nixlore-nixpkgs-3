From: "Mohammed Kamal" <xfoxawy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sendgrid-python: init at 6.1.1
Date: Tue, 28 Jan 2020 01:00:51 +0000
Message-ID: <78649.patch.ecf04a07a09a@nixpkgs.nixlore.dev>
In-Reply-To: <78649@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649/commits/ecf04a07a09a3bcaf1d3fc218eb3a37d0f7f6125
X-GitHub-Login: xfoxawy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-http-client/default.nix | 4 +++-
 pkgs/development/python-modules/sendgrid/default.nix          | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-http-client/default.nix b/pkgs/development/python-modules/python-http-client/default.nix
index fac3fe3229ab..ad0568d38efd 100644
--- a/pkgs/development/python-modules/python-http-client/default.nix
+++ b/pkgs/development/python-modules/python-http-client/default.nix
@@ -16,7 +16,9 @@ buildPythonPackage rec {
  propagatedBuildInputs = [ mock ];
  
   meta = with lib; {
-    description = "Twilio SendGrid Quickly and easily access any RESTful or RESTful-like API.";
+    description = "Twilio SendGrid Quickly and easily access any RESTful or RESTful-like API";
     homepage = https://pypi.org/project/python-http-client/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ xfoxawy ];
   };
 }
\ No newline at end of file
diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
index 732395964bf0..65193036b877 100644
--- a/pkgs/development/python-modules/sendgrid/default.nix
+++ b/pkgs/development/python-modules/sendgrid/default.nix
@@ -28,5 +28,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Twilio SendGrid library for Python";
     homepage = https://pypi.org/project/sendgrid/;
+    license = licenses.mit;
+    maintainers = with maintainers; [ xfoxawy ];
   };
 }
\ No newline at end of file
