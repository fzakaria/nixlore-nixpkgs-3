From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] lutris: minor nitpicks
Date: Sat, 23 Jun 2018 01:23:07 +0000
Message-ID: <42408.patch.0f34eab186a5@nixpkgs.nixlore.dev>
In-Reply-To: <42408@nixpkgs.nixlore.dev>
References: <42408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42408/commits/0f34eab186a51786cb539a96bd9d5e1f5d6d6216
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index e1892b706366..13b721fad921 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -7,13 +7,14 @@ let
   lutris = buildPythonApplication rec {
     name = "lutris-${version}";
     version = "v0.4.18";
+
     enableParallelBuilding = true;
     nativeBuildInputs = [ wrapGAppsHook ];
 
     src = fetchFromGitHub {
       owner = "lutris";
       repo = "lutris";
-      rev = "${version}";
+      rev = version;
       sha256 = "1pgvk3qaaph1dlkrc5cq2jifr3yqlhnqsfa0wkaqzssh9acd5q9b";
     };
 
@@ -53,6 +54,7 @@ let
     startupNotify = "false";
   };
 in
+
 buildFHSUserEnv rec {
   name = "lutris";
   targetPkgs = pkgs: with pkgs; [ lutris xrandr xterm wine ];
