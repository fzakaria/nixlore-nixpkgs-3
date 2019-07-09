From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] victor-mono: fetch from URL based on version for future's sake
Date: Tue, 09 Jul 2019 20:43:55 +0000
Message-ID: <64544.patch.86cf13ea748f@nixpkgs.nixlore.dev>
In-Reply-To: <64544@nixpkgs.nixlore.dev>
References: <64544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64544/commits/86cf13ea748fa0995dd7084d80601aa21a638a5b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(thanks reviewer!)
---
 pkgs/data/fonts/victor-mono/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
index d159313f27b5..df34fb483fea 100644
--- a/pkgs/data/fonts/victor-mono/default.nix
+++ b/pkgs/data/fonts/victor-mono/default.nix
@@ -5,7 +5,7 @@ let
 in fetchzip rec {
   name = "victor-mono-${version}";
 
-  url = "https://github.com/rubjo/victor-mono/archive/v1.2.1.zip";
+  url = "https://github.com/rubjo/victor-mono/archive/v${version}.zip";
 
   # Grab VictorMonoAll.zip via versioned zip from github,
   # instead of unversioned URL on main website.
