From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lesspass-cli: fix broken build
Date: Thu, 12 Sep 2019 19:57:53 +0000
Message-ID: <68612.patch.2c1ed1cb84dd@nixpkgs.nixlore.dev>
In-Reply-To: <68612@nixpkgs.nixlore.dev>
References: <68612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68612/commits/2c1ed1cb84ddaef9547276fb55bd97b42536fe76
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/lesspass-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/lesspass-cli/default.nix b/pkgs/tools/security/lesspass-cli/default.nix
index 76732170079c..06932da9c5a3 100644
--- a/pkgs/tools/security/lesspass-cli/default.nix
+++ b/pkgs/tools/security/lesspass-cli/default.nix
@@ -9,8 +9,8 @@ buildPythonApplication rec {
   version = "9.0.0";
 
   src = fetchFromGitHub {
-    owner = repo;
-    repo = repo;
+    owner = "lesspass";
+    repo = "lesspass";
     rev = version;
     sha256 = "1mdv0c0fn4d72iigy8hz4s7kf7q3pg4gjjadxwxyjwsalapnsapk";
   };
