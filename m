From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.django-debug-toolbar: disable tests
Date: Fri, 01 Jan 2027 23:55:31 +0000
Message-ID: <610364.patch.d8594b5e2ca9@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/d8594b5e2ca9e8c242311d9f5fadbaa80806a613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They require the insecure html5lib package.
---
 .../python-modules/django-debug-toolbar/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
index 8f8bb77efe9b..3af322c7db52 100644
--- a/pkgs/development/python-modules/django-debug-toolbar/default.nix
+++ b/pkgs/development/python-modules/django-debug-toolbar/default.nix
@@ -54,6 +54,9 @@ buildPythonPackage rec {
     pygments
   ];
 
+  # html5lib is marked insecure
+  doCheck = false;
+
   checkPhase = ''
     runHook preCheck
     python -m django test tests
