From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wget: add upstream fix for CVE-2026-58470 patch regression
Date: Sat, 02 Jan 2027 02:01:49 +0000
Message-ID: <610396.patch.568f06d93544@nixpkgs.nixlore.dev>
In-Reply-To: <610396@nixpkgs.nixlore.dev>
References: <610396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610396/commits/568f06d93544cfbcb21b24459d5f93b1c9c8dcef
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream security patch 43d3ba933 for CVE-2026-58470 added in nixpkgs
PR #539576 broke build/test on i686-linux. This adds the upstream
follow-up patch addressing this regression.
---
 pkgs/by-name/wg/wget/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wg/wget/package.nix b/pkgs/by-name/wg/wget/package.nix
index c5435366569a..6371d62a853a 100644
--- a/pkgs/by-name/wg/wget/package.nix
+++ b/pkgs/by-name/wg/wget/package.nix
@@ -44,6 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/gnuwget/wget/-/commit/43d3ba9336bc94937e6fae2365c6ffd30c34ffcf.patch";
       hash = "sha256-aR5lW8t6ME2Os/NPXjFaUbNr3QuiUSQKsa2Zk292mrk=";
     })
+    (fetchpatch {
+      name = "fix-cve-2026-58470-regression";
+      url = "https://gitlab.com/gnuwget/wget/-/commit/01ff771caac1958662ca8665eed2021ec386a7af.patch";
+      hash = "sha256-tu/C9WRC8jc0ytiJ1Z1kjgdCAZ6EN2I2A+E9MQnAKSY=";
+    })
     (fetchpatch {
       name = "fix-cve-2026-58469";
       url = "https://gitlab.com/gnuwget/wget/-/commit/37a40fcb450153f69537c7cbc2a7a4fb0b6f7826.patch";
