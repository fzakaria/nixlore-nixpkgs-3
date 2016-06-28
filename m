From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] travis: only fetch top commit
Date: Tue, 28 Jun 2016 16:59:12 +0000
Message-ID: <16580.patch.e2d01f3b2e46@nixpkgs.nixlore.dev>
In-Reply-To: <16580@nixpkgs.nixlore.dev>
References: <16580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16580/commits/e2d01f3b2e46a971c1bf3b7f5bb9be102e70542d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make travis only fetch the top level commit instead of
fetching the top 50 (default). Nox should be able fetch other commits on
an as-needed basis.
---
 .travis.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.travis.yml b/.travis.yml
index fd6ef3356d2a..c3e004e64a9e 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -22,3 +22,5 @@ cache:
     directories:
         - $HOME/nix-1.11.2-x86_64-linux/
         - $HOME/nix-1.11.2-x86_64-darwin/
+git:
+    depth: 1
