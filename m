From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPython*: propagate setuptools
Date: Sun, 08 Sep 2019 15:06:12 +0000
Message-ID: <68314.patch.eae7f5876e57@nixpkgs.nixlore.dev>
In-Reply-To: <68314@nixpkgs.nixlore.dev>
References: <68314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68314/commits/eae7f5876e57874119a92570bcc9eabda3df0aa2
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was accidentally removed in
7e28bf5d8181926e600a222cb70180519d09726. Longer-term, we should not
propagate setuptools though, and let derivations explicitly declare
whether they require setuptools during runtime.
---
 .../development/interpreters/python/mk-python-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 700894eda6de..7a85af221a35 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -128,7 +128,10 @@ let
 
   buildInputs = buildInputs ++ pythonPath;
 
-  propagatedBuildInputs = propagatedBuildInputs ++ [ python ];
+  propagatedBuildInputs = propagatedBuildInputs ++ [ python
+  ] ++ lib.optionals (format == "setuptools") [
+    setuptools
+  ];
 
   inherit strictDeps;
 
