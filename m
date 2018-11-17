From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fetchFromGitLab: add tag argument
Date: Sat, 17 Nov 2018 11:47:03 +0000
Message-ID: <50492.patch.621d2ad3435f@nixpkgs.nixlore.dev>
In-Reply-To: <50492@nixpkgs.nixlore.dev>
References: <50492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50492/commits/621d2ad3435fc2fc30eb39d0b9fe851fa42d4341
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e9ee8797ff1..0f03bfa8b4c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -310,13 +310,20 @@ with pkgs;
 
   # gitlab example
   fetchFromGitLab = {
-    owner, repo, rev, domain ? "gitlab.com", name ? "source", group ? null,
+    owner, repo, rev ? null, tag ? null, domain ? "gitlab.com", name ? "source", group ? null,
     ... # For hash agility
-  }@args: fetchzip ({
+  }@args:
+  if (rev == null) == (tag == null) then
+    throw "fetchFromGitLab requires either tag, or rev argument"
+  else let
+    revOrTag = if tag != null
+      then "refs/tags/${tag}"
+      else rev;
+  in fetchzip ({
     inherit name;
-    url = "https://${domain}/api/v4/projects/${lib.optionalString (group != null) "${group}%2F"}${owner}%2F${repo}/repository/archive.tar.gz?sha=${rev}";
+    url = "https://${domain}/api/v4/projects/${lib.optionalString (group != null) "${group}%2F"}${owner}%2F${repo}/repository/archive.tar.gz?sha=${lib.escapeUriSegment revOrTag}";
     meta.homepage = "https://${domain}/${lib.optionalString (group != null) "${group}/"}${owner}/${repo}/";
-  } // removeAttrs args [ "domain" "owner" "group" "repo" "rev" ]) // { inherit rev; };
+  } // removeAttrs args [ "domain" "owner" "group" "repo" "rev" "tag" ]) // { rev = revOrTag; };
 
   # gitweb example, snapshot support is optional in gitweb
   fetchFromRepoOrCz = {
