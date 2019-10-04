From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Expand checkInputs with deps for plugins
Date: Fri, 04 Oct 2019 12:25:29 +0000
Message-ID: <70392.patch.a4eb5c364017@nixpkgs.nixlore.dev>
In-Reply-To: <70392@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392/commits/a4eb5c3640172e837a3c2ba584cb2808c9fe971d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a user overrides the beets package using an overlay in his config
(using overlays for example), he might disable several built-in plugins
and some their tests will fail.
---
 pkgs/tools/audio/beets/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 241e552b05c3..21cf24f9e170 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -164,6 +164,11 @@ in pythonPackages.buildPythonApplication rec {
     nose
     rarfile
     responses
+    # The following are plugin's deps but there are tests for them so we add them
+    # to our input no matter what the user may override in his overlays.
+    pyxdg
+    pylast
+    discogs_client
   ];
 
   patches = [
