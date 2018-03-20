From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib: Add `lib.platforms.windows`
Date: Tue, 20 Mar 2018 16:14:30 +0000
Message-ID: <37460.patch.d9a180023962@nixpkgs.nixlore.dev>
In-Reply-To: <37460@nixpkgs.nixlore.dev>
References: <37460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37460/commits/d9a1800239620425ef3608487f87002b1a4d1437
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
