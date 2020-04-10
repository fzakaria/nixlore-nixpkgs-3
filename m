From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluidasserts: mark broken
Date: Fri, 10 Apr 2020 18:46:17 +0000
Message-ID: <84928.patch.d9483ebddd44@nixpkgs.nixlore.dev>
In-Reply-To: <84928@nixpkgs.nixlore.dev>
References: <84928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84928/commits/d9483ebddd4436230afd591ca6c46c22ae007bd2
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency tree pins many versions to a patch number,
makes it too fragile with how often the packages get bumped.
---
 pkgs/development/python-modules/fluidasserts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
index 7275199fca4d..13e6f14d9d0f 100644
--- a/pkgs/development/python-modules/fluidasserts/default.nix
+++ b/pkgs/development/python-modules/fluidasserts/default.nix
@@ -205,5 +205,6 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       kamadorueda
     ];
+    broken = true; # dependency tree is too fragile for nixpkgs
   };
 }
