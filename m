From: "justinwoo" <moomoowoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix fetchFromGitLab to use repository archive downloads
Date: Sun, 30 Dec 2018 11:17:17 +0000
Message-ID: <53073.patch.b12c3bb050c4@nixpkgs.nixlore.dev>
In-Reply-To: <53073@nixpkgs.nixlore.dev>
References: <53073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53073/commits/b12c3bb050c42ca63a77907b2271446b74b59ca3
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* aligns with fetchFromGitHub's use of repository archive links

* fixes broken archive fetching due to GitLab API issues

Avoids GitLab API issues such as
<https://gitlab.com/gitlab-org/gitlab-ce/issues/38537> (see also
<https://gitlab.com/gitlab-org/gitlab-ce/issues/47336#note_103430000>,
<https://gitlab.com/gitlab-com/support-forum/issues/4015>, et al)

* fixes #48215

* Allows many emacsMelpa packages to be built (e.g. shrink-path)
---
 pkgs/build-support/fetchgitlab/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index be110cf8393e..7e8c09b43c58 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -3,8 +3,11 @@
 # gitlab example
 { owner, repo, rev, domain ? "gitlab.com", name ? "source", group ? null
 , ... # For hash agility
-}@args: fetchzip ({
+}@args: fetchzip (
+let
+  repo-url = "https://${domain}/${lib.optionalString (group != null) "${group}/"}${owner}/${repo}/";
+in {
   inherit name;
-  url = "https://${domain}/api/v4/projects/${lib.optionalString (group != null) "${lib.replaceStrings ["."] ["%2E"] group}%2F"}${lib.replaceStrings ["."] ["%2E"] owner}%2F${lib.replaceStrings ["."] ["%2E"] repo}/repository/archive.tar.gz?sha=${rev}";
-  meta.homepage = "https://${domain}/${lib.optionalString (group != null) "${group}/"}${owner}/${repo}/";
+  url = "${repo-url}-/archive/${rev}/${repo}.${rev}.tar.gz";
+  meta.homepage = repo-url;
 } // removeAttrs args [ "domain" "owner" "group" "repo" "rev" ]) // { inherit rev; }
