From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: fix build with LLVM 23 as default
Date: Tue, 22 Dec 2026 21:32:42 +0000
Message-ID: <606154.patch.91e4eab23e8f@nixpkgs.nixlore.dev>
In-Reply-To: <606154@nixpkgs.nixlore.dev>
References: <606154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606154/commits/91e4eab23e8f39f84883ab7bd84681754c91781f
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gitlab-query-language gem doesn't work with LLVM 23, because of a too
old rb-sys version even in the main branch of gitlab-query-language (at
time of writing). This introduces a workaround for that.
---
 pkgs/by-name/gi/gitlab/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index a5f552548d26..983a22a502c5 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -163,10 +163,14 @@ let
               export CARGO_HOME="$(mktemp -d)"
               mv Cargo.lock ext/gitlab_query_language/Cargo.lock
               cd ext/gitlab_query_language
+
+              # the currently (GitLab 19.5) locked version of rb-sys is incompatible with LLVM 23
+              cargo update -p rb-sys
+
               cargo fetch
             '';
 
-            hash = "sha256-UzkRSxL+W+nhIHafqxgpUxv++4HSgLo1I42l+Ijv3Pk=";
+            hash = "sha256-eZgDU234Pgx66hubMqwlQYrkziTdOl6F/NZxgJ3LkwI=";
           };
 
         postPatch = ''
