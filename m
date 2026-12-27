From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfish: patch package name in setup.py
Date: Sun, 27 Dec 2026 13:55:59 +0000
Message-ID: <608060.patch.9486992d81b1@nixpkgs.nixlore.dev>
In-Reply-To: <608060@nixpkgs.nixlore.dev>
References: <608060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608060/commits/9486992d81b1b2f83bc80fb8129eb3b594366a51
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfish/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/je/jellyfish/package.nix b/pkgs/by-name/je/jellyfish/package.nix
index 0b00dcd4f722..e0d9f93f9db6 100644
--- a/pkgs/by-name/je/jellyfish/package.nix
+++ b/pkgs/by-name/je/jellyfish/package.nix
@@ -17,6 +17,11 @@ python3Packages.buildPythonApplication {
     hash = "sha256-IwqXR7oeQjFV4MGadqg1Y6a5tUYb3MdT2L6kDs5JvTo=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'name = "jellylanguage",' 'name = "jellyfish",'
+  '';
+
   build-system = [ python3Packages.setuptools ];
 
   dependencies = [ python3Packages.sympy ];
