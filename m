From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pandas: fix evaluation
Date: Sun, 22 Oct 2017 08:38:45 +0000
Message-ID: <30679.patch.c447fc4aaaf6@nixpkgs.nixlore.dev>
In-Reply-To: <30679@nixpkgs.nixlore.dev>
References: <30679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30679/commits/c447fc4aaaf65e8be97ea860731cba63383cf0a2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 7bab184bb2a0..668fd2706a2b 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -54,6 +54,8 @@ in buildPythonPackage rec {
     xlwt
   ];
 
+  doCheck = false;
+
   # For OSX, we need to add a dependency on libcxx, which provides
   # `complex.h` and other libraries that pandas depends on to build.
   postPatch = optionalString isDarwin ''
