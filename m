From: "Fedi Jamoussi" <Fedi.Jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply batched suggestions from code review
Date: Mon, 14 Dec 2026 08:26:48 +0000
Message-ID: <602236.patch.80cc4e41ceda@nixpkgs.nixlore.dev>
In-Reply-To: <602236@nixpkgs.nixlore.dev>
References: <602236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602236/commits/80cc4e41cedaee97f6e6a1d929b4139983d6e368
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thomas Gerbet <thomas@gerbet.me>
---
 pkgs/by-name/pi/pixelfed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
index 3463fe08957a..e24ea97e0b4c 100644
--- a/pkgs/by-name/pi/pixelfed/package.nix
+++ b/pkgs/by-name/pi/pixelfed/package.nix
@@ -43,12 +43,12 @@ phpPackage.buildComposerProject2 (finalAttrs: {
   patches = [
     # https://github.com/NixOS/nixpkgs/issues/599352
     (fetchpatch2 {
-      name = "matches-actor-url-concern.patch";
+      name = "CVE-2026-144668_matches-actor-url-concern.patch";
       url = "https://github.com/pixelfed/pixelfed/commit/d9d2a9d2e6891f6c1269da9c9c4051676e4c7098.patch?full_index=1";
       hash = "sha256-5Ob6CcDD4f8lcaCoGj7WU9ZfW2DInDCXqu9xM99RvJM=";
     })
     (fetchpatch2 {
-      name = "update-deleteWorker-job.patch";
+      name = "CVE-2026-144668_update-deleteWorker-job.patch";
       url = "https://github.com/pixelfed/pixelfed/commit/a782bba6363838a04883de8685499576ad8ba3ce.patch?full_index=1";
       hash = "sha256-44gzxWCdGYA9ndfqpZBDzbpz7dJnwzrAduK0vO5SAw4=";
     })
