From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] lib: Add `lib.platforms.windows`
Date: Sun, 18 Mar 2018 17:55:47 +0000
Message-ID: <37337.patch.6afaa7482607@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337/commits/6afaa7482607a56da8b48d52479f77456c672fe8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9a1800239620425ef3608487f87002b1a4d1437)
---
 lib/systems/for-meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/for-meta.nix b/lib/systems/for-meta.nix
index 3402fa0ca19b..63f24b465355 100644
--- a/lib/systems/for-meta.nix
+++ b/lib/systems/for-meta.nix
@@ -24,6 +24,7 @@ in rec {
   netbsd  = [ patterns.isNetBSD ];
   openbsd = [ patterns.isOpenBSD ];
   unix    = patterns.isUnix; # Actually a list
+  windows = [ patterns.isWindows ];
 
   inherit (lib.systems.doubles) mesaPlatforms;
 }
