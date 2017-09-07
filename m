From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.buildEnv: install out and lib outputs
Date: Thu, 07 Sep 2017 14:28:36 +0000
Message-ID: <29079.patch.ba08b9156f44@nixpkgs.nixlore.dev>
In-Reply-To: <29079@nixpkgs.nixlore.dev>
References: <29079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29079/commits/ba08b9156f4409f005a42b8f2a80ad62ca807fdf
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for example for Caffe which places its binaries into a separate `bin`
output.
---
 pkgs/development/interpreters/python/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 9f355ddefda7..906d3bf28917 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -14,6 +14,8 @@ let
     inherit paths;
     inherit ignoreCollisions;
 
+    extraOutputsToInstall = [ "out" "lib" ];
+
     postBuild = ''
       . "${makeWrapper}/nix-support/setup-hook"
 
