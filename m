From: "Antoine R. Dumont" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add org-trello derivation
Date: Sun, 15 Mar 2015 16:43:22 +0000
Message-ID: <6818.patch.d8072196bd8a@nixpkgs.nixlore.dev>
In-Reply-To: <6818@nixpkgs.nixlore.dev>
References: <6818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6818/commits/d8072196bd8af2b13b5e679c24d684f708d92d61
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 25d682a7b619..035ba621186e 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -681,6 +681,28 @@ let self = _self // overrides;
     meta = { license = gpl3Plus; };
   };
 
+  org-trello = melpaBuild rec {
+    pname = "org-trello";
+    version = "0.6.9.2";
+    src = fetchFromGitHub {
+      owner = "org-trello";
+      repo = pname;
+      rev = "5656f32d3624b3c82014658aef88ffa47c0fca7b";
+      sha256 = "0781prmxbx3lmylma63vw80rix7dmhy8861jz4cbqmkfid6d3x73";
+    };
+    packageRequires = [ request-deferred deferred dash s ];
+    files = [ "org-trello-*.el" ];
+    meta = {
+      description = "Org minor mode - 2-way sync org & trello";
+      longDescription = ''
+        Org-trello is an emacs minor mode that extends org-mode with
+        Trello abilities.
+      '';
+      homepage = https://org-trello.github.io;
+      license = gpl3Plus;
+    };
+  };
+
   pkg-info = melpaBuild rec {
     pname   = "pkg-info";
     version = "20140610";
