From: "Richard Scharf" <72913455+RichardScharf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] madness-interactive-reloaded: disable IL trimming for full mod support
Date: Sat, 12 Dec 2026 20:28:55 +0000
Message-ID: <601528.patch.507db64e12fe@nixpkgs.nixlore.dev>
In-Reply-To: <601528@nixpkgs.nixlore.dev>
References: <601528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601528/commits/507db64e12fe72146a550e077a342b9af4d11b99
X-GitHub-Login: RichardScharf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/madness-interactive-reloaded/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ma/madness-interactive-reloaded/package.nix b/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
index 99aea6eda8cc..8e817d330989 100644
--- a/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
+++ b/pkgs/by-name/ma/madness-interactive-reloaded/package.nix
@@ -109,8 +109,6 @@ buildDotnetModule rec {
   env.DOTNET_ROOT = "${dotnet-sdk}/share/dotnet";
 
   dotnetFlags = [
-    "-p:PublishTrimmed=true"
-    "-p:TrimMode=partial"
     "-p:DebugType=none"
   ];
 
