From: "Christoph Neuroth" <christoph.neuroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] http-prompt: Allow installation on Mac OS
Date: Sat, 17 Aug 2019 05:59:40 +0000
Message-ID: <66743.patch.4ef579143c79@nixpkgs.nixlore.dev>
In-Reply-To: <66743@nixpkgs.nixlore.dev>
References: <66743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66743/commits/4ef579143c7938b3031aea230b04cbb90f6fe024
X-GitHub-Login: c089
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original pkg author noted that they could only test on linux. I'm running
this package on Mac OS without problems.
---
 pkgs/tools/networking/http-prompt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/http-prompt/default.nix b/pkgs/tools/networking/http-prompt/default.nix
index 78dc52905d83..cfd4658f63f8 100644
--- a/pkgs/tools/networking/http-prompt/default.nix
+++ b/pkgs/tools/networking/http-prompt/default.nix
@@ -30,6 +30,6 @@ pythonPackages.buildPythonApplication rec {
     homepage = https://github.com/eliangcs/http-prompt;
     license = licenses.mit;
     maintainers = with maintainers; [ matthiasbeyer ];
-    platforms = platforms.linux; # can only test on linux
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
