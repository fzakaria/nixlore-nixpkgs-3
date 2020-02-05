From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] vit: fix tests
Date: Wed, 05 Feb 2020 21:11:51 +0000
Message-ID: <79293.patch.ac782ad4b2ea@nixpkgs.nixlore.dev>
In-Reply-To: <79293@nixpkgs.nixlore.dev>
References: <79293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79293/commits/ac782ad4b2eaeac85091549ddb47334d2b8fb45f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vit/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/vit/default.nix b/pkgs/applications/misc/vit/default.nix
index 9953af19d90d..506ab5599199 100644
--- a/pkgs/applications/misc/vit/default.nix
+++ b/pkgs/applications/misc/vit/default.nix
@@ -1,6 +1,8 @@
 { lib
 , python3Packages
-, taskwarrior }:
+, taskwarrior
+, glibcLocales
+}:
 
 with python3Packages;
 
@@ -21,6 +23,8 @@ buildPythonApplication rec {
     urwid
   ];
 
+  checkInputs = [ glibcLocales ];
+
   makeWrapperArgs = [ "--suffix" "PATH" ":" "${taskwarrior}/bin" ];
 
   preCheck = ''
