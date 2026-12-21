From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] qui: drop the TMPDIR preCheck
Date: Mon, 21 Dec 2026 23:17:37 +0000
Message-ID: <605759.patch.c616331d32e6@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/c616331d32e6ebcc326602c1ac37298087cc8daf
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231737.4E4t93qBcj9HtpmpVbus8c2bdGZbJVYYY6RlQHNHI-M@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index f3df0eb1dbbb..a7c5ca11cde9 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -77,16 +77,6 @@ buildGo127Module (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # some season-pack tests use non-existent source paths (e.g. /media/...) and
-  # assert on a same-filesystem check that resolves them up to /. go's
-  # t.TempDir honours $TMPDIR, which defaults to /build. so just point it to
-  # something sane. We use realpath, because on macOS it's symliked to
-  # /private/tmp during the build, and tests were failing when comparing
-  # non-resolved paths to resolved paths.
-  preCheck = ''
-    export TMPDIR="$(realpath /tmp)"
-  '';
-
   checkFlags =
     let
       # The capture tests find go-qbittorrent's fixtures with `go list -m`,
