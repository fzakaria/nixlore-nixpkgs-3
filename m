From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.html5lib: mark inecure
Date: Fri, 01 Jan 2027 23:55:27 +0000
Message-ID: <610364.patch.24c6726ee269@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/24c6726ee269655d37abdcd1899ff37ad1594c03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101235527.NgcgIu-Nx5-IOKRyH1O-XHpjlxdAGEsabsw41cwLZmY@z>

---
 pkgs/development/python-modules/html5lib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/html5lib/default.nix b/pkgs/development/python-modules/html5lib/default.nix
index 63ccf4c8f2a5..73b4aad4d4f3 100644
--- a/pkgs/development/python-modules/html5lib/default.nix
+++ b/pkgs/development/python-modules/html5lib/default.nix
@@ -54,6 +54,10 @@ buildPythonPackage {
       conform to the WHATWG HTML specification, as is implemented by all
       major web browsers.
     '';
+    knownVulnerabilities = [
+      # affects bleach because they vendor html5lib
+      "GHSA-gj48-438w-jh9v"
+    ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       prikhi
