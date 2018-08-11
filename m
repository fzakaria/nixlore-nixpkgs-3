From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Add the virtualbox-extpack as a top-level package.
Date: Sat, 11 Aug 2018 12:50:21 +0000
Message-ID: <44896.patch.60f2b476e4f7@nixpkgs.nixlore.dev>
In-Reply-To: <44896@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896/commits/60f2b476e4f72e8782a14a6ad2382d6eea46b46a
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cd0eb706aea..e18ae895e92e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18864,6 +18864,8 @@ with pkgs;
     headless = true;
   });
 
+  virtualbox-extpack = callPackage ../applications/virtualization/virtualbox/extpack.nix { };
+
   virtualglLib = callPackage ../tools/X11/virtualgl/lib.nix {
     fltk = fltk13;
   };
