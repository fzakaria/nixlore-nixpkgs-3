From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gitlab-shell: export GOCACHE in the installPhase
Date: Tue, 26 Mar 2019 22:19:58 +0000
Message-ID: <58413.patch.3c11d7a1a0f3@nixpkgs.nixlore.dev>
In-Reply-To: <58413@nixpkgs.nixlore.dev>
References: <58413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58413/commits/3c11d7a1a0f3fee76669bbc1b3d3ba0b59a3d9f3
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TMPDIR, in `GOCACHE = "$TMPDIR";`, will not be intepreted  when it's set
outside of a phase.

(cherry picked from commit 483d823ec4dace48815fa00596b9589142ae2350)
---
 .../version-management/gitlab/gitlab-shell/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
index 0ee6655ef016..c3199142da3f 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
   patches = [ ./remove-hardcoded-locations.patch ];
 
   installPhase = ''
+    export GOCACHE="$TMPDIR/go-cache"
+
     ruby bin/compile
     mkdir -p $out/
     cp -R . $out/
