From: "Antoine R. Dumont" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] org-trello: fix inclusion files pattern
Date: Sat, 12 Sep 2015 17:56:43 +0000
Message-ID: <9832.patch.46b8f68ae749@nixpkgs.nixlore.dev>
In-Reply-To: <9832@nixpkgs.nixlore.dev>
References: <9832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9832/commits/46b8f68ae749335e59fbb7b52a9cd4bfbe0c6712
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index b8a609fb83a6..c6a458e8dffe 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -1044,7 +1044,7 @@ let self = _self // overrides;
       sha256 = "1561nxjva8892via0l8315y3fih4r4q9gzycmvh33db8gqzq4l86";
     };
     packageRequires = [ request-deferred deferred dash-functional s ];
-    files = [ "org-trello-*.el" ];
+    files = [ "org-trello*.el" ];
     meta = {
       description = "Org minor mode - 2-way sync org & trello";
       longDescription = ''
