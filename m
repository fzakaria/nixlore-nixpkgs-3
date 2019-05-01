From: "royneary" <christian@ulrich.earth>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitAndTools.git-bug: fix --version output
Date: Wed, 01 May 2019 21:50:23 +0000
Message-ID: <60677.patch.29678b9b7dee@nixpkgs.nixlore.dev>
In-Reply-To: <60677@nixpkgs.nixlore.dev>
References: <60677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60677/commits/29678b9b7dee4d255b7a5c74bdebecabfeac903c
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-bug/default.nix   | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/git-bug/default.nix b/pkgs/applications/version-management/git-and-tools/git-bug/default.nix
index 758f49bc64f6..fb2b5a317a96 100644
--- a/pkgs/applications/version-management/git-and-tools/git-bug/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-bug/default.nix
@@ -15,6 +15,13 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
+  buildFlagsArray = ''
+    -ldflags= 
+      -X ${goPackagePath}/commands.GitCommit=${rev}
+      -X ${goPackagePath}/commands.GitLastTag=${version}
+      -X ${goPackagePath}/commands.GitExactTag=${version}
+  '';
+
   postInstall = ''
     cd go/src/${goPackagePath}
     install -D -m 0644 misc/bash_completion/git-bug "$bin/etc/bash_completion.d/git-bug"
