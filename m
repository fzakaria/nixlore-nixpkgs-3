From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] egg2nix: Fix transitive dependencies.
Date: Mon, 27 Oct 2014 11:52:58 +0000
Message-ID: <4682.patch.685734f76f69@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682/commits/685734f76f69c5a0446c2e0a7aac1ce44ef761a7
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are also dependencies of http-client, but egg2nix uses them itself
too.
---
 pkgs/development/tools/egg2nix/chicken-eggs.scm | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/egg2nix/chicken-eggs.scm b/pkgs/development/tools/egg2nix/chicken-eggs.scm
index aae0c3f7a625..d847ae9e29b9 100644
--- a/pkgs/development/tools/egg2nix/chicken-eggs.scm
+++ b/pkgs/development/tools/egg2nix/chicken-eggs.scm
@@ -1,4 +1,5 @@
 ;; Eggs used by egg2nix
-matchable
 http-client
-
+intarweb
+matchable
+uri-common
