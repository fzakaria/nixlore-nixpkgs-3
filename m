From: "Tom Doggett" <nocoolnametom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Adding Tom Doggett to maintainers and streamlining gcalci parameters.
Date: Sun, 12 Feb 2017 23:35:30 +0000
Message-ID: <22725.patch.e5448ab466ae@nixpkgs.nixlore.dev>
In-Reply-To: <22725@nixpkgs.nixlore.dev>
References: <22725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22725/commits/e5448ab466aeb58ca178a0b107fa874e47ae57b4
X-GitHub-Login: nocoolnametom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                        | 1 +
 pkgs/applications/misc/gcalcli/default.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index cd9ced5832fc..c9185effe3f5 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -338,6 +338,7 @@
   nico202 = "Nicolò Balzarotti <anothersms@gmail.com>";
   NikolaMandic = "Ratko Mladic <nikola@mandic.email>";
   nixy = "Andrew R. M. <andrewmiller237@gmail.com>";
+  nocoolnametom = "Tom Doggett <nocoolnametom@gmail.com>";
   notthemessiah = "Brian Cohen <brian.cohen.88@gmail.com>";
   np = "Nicolas Pouillard <np.nix@nicolaspouillard.fr>";
   nslqqq = "Nikita Mikhailov <nslqqq@gmail.com>";
diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
index 7d5f16cfde19..7560a8bfeb40 100644
--- a/pkgs/applications/misc/gcalcli/default.nix
+++ b/pkgs/applications/misc/gcalcli/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, pkgs, lib, python, pythonPackages }:
+{ fetchFromGitHub, lib, pythonPackages }:
 
 pythonPackages.buildPythonApplication rec {
   version = "3.4.0";
@@ -26,5 +26,6 @@ pythonPackages.buildPythonApplication rec {
     homepage = https://github.com/insanum/gcalcli;
     description = "CLI for Google Calendar";
     license = licenses.mit;
+    maintainers = [ maintainers.nocoolnametom ];
   };
 }
