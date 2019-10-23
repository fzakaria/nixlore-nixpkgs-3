From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pipenv: add back wrapper
Date: Wed, 23 Oct 2019 07:10:07 +0000
Message-ID: <71778.patch.48cec55566c8@nixpkgs.nixlore.dev>
In-Reply-To: <71778@nixpkgs.nixlore.dev>
References: <71778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71778/commits/48cec55566c84ba56d925b3d9c6535a74dca92be
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that when creating a virtualenv, it ignores what has been injected
into `sys.path` with the magical sed expression. Also, `NIX_PYTHONPATH` is
not used.

Likely a subprocess is invoked in which case both are no longer visible.
That's the reason `PYTHONPATH` needs to be used.
---
 pkgs/development/tools/pipenv/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 1b4815a8687d..b6c8c1decfec 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -33,6 +33,10 @@ buildPythonApplication rec {
   ];
 
   doCheck = false;
+  makeWrapperArgs = [
+    "--set PYTHONPATH \".:$PYTHONPATH\""
+    "--set PIP_IGNORE_INSTALLED 1"
+  ];
 
   meta = with lib; {
     description = "Python Development Workflow for Humans";
