From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.black: fix tests in sandbox mode on Darwin
Date: Mon, 24 Jun 2019 14:16:35 +0000
Message-ID: <63733.patch.e5825539cd17@nixpkgs.nixlore.dev>
In-Reply-To: <63733@nixpkgs.nixlore.dev>
References: <63733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63733/commits/e5825539cd17476d615c606edbd2e5573c511863
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #63722
---
 pkgs/development/python-modules/black/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index fc729dd399d2..f17f94387f3e 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -15,6 +15,10 @@ buildPythonPackage rec {
 
   checkInputs =  [ pytest glibcLocales ];
 
+  # Necessary for the tests to pass on Darwin with sandbox enabled.
+  # Black starts a local server and needs to bind a local address.
+  __darwinAllowLocalNetworking = true;
+
   # Don't know why these tests fails
   checkPhase = ''
     LC_ALL="en_US.UTF-8" pytest \
