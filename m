From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-scripts: improve purity
Date: Thu, 15 Jan 2015 02:28:50 +0000
Message-ID: <5779.patch.54f3b501319b@nixpkgs.nixlore.dev>
In-Reply-To: <5779@nixpkgs.nixlore.dev>
References: <5779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5779/commits/54f3b501319b9fb73800fd30aa4b7d41f8a9f3b9
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set HOME to /homeless-shelter to prevent things like git hooks from
running

Closes #5777
---
 pkgs/tools/package-management/nix-prefetch-scripts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 84439136d49e..07cbd99a10ba 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation {
         wrapArgs="$wrapArgs --prefix PATH : $dep/bin"
       done
       wrapArgs="$wrapArgs --prefix PATH : ${gnused}/bin"
+      wrapArgs="$wrapArgs --set HOME : /homeless-shelter"
       wrapProgram $out/bin/$name $wrapArgs
     }
 
