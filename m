From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-of-theseus: fix wrong version
Date: Sat, 02 Jan 2027 05:17:51 +0000
Message-ID: <610439.patch.6d504d090de6@nixpkgs.nixlore.dev>
In-Reply-To: <610439@nixpkgs.nixlore.dev>
References: <610439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610439/commits/6d504d090de6ebe8a6a38515e12d5a7e23a1d241
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream stopped tagging releases, causing the
update script to select an outdated version.
---
 pkgs/by-name/gi/git-of-theseus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
index 3b63931140b6..685f78c6bd67 100644
--- a/pkgs/by-name/gi/git-of-theseus/package.nix
+++ b/pkgs/by-name/gi/git-of-theseus/package.nix
@@ -5,7 +5,7 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "git-of-theseus";
-  version = "0.2.0";
+  version = "0.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
