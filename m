From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gitlab: drop frontend_islands_yarn_hash from update.py
Date: Tue, 15 Dec 2026 06:05:08 +0000
Message-ID: <602647.patch.34a186761d6b@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647/commits/34a186761d6bbc91a8bd37bd1341fc8d05a629fd
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215060508.JQr3UGOMLpuPtDRJReM-ekeXDU9RZ_fjPz2jzKahXVc@z>

Assisted-by: Google Gemini 4
---
 pkgs/by-name/gi/gitlab/update.py | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab/update.py b/pkgs/by-name/gi/gitlab/update.py
index 042cd13f4c34..2e75739fd949 100755
--- a/pkgs/by-name/gi/gitlab/update.py
+++ b/pkgs/by-name/gi/gitlab/update.py
@@ -123,7 +123,6 @@ class GitLabRepo:
             version=self.rev2version(rev),
             repo_hash=self.get_git_hash(rev),
             yarn_hash=self.get_yarn_hash(rev),
-            frontend_islands_yarn_hash=self.get_yarn_hash(rev, "/ee/frontend_islands/yarn.lock"),
             owner=self.owner,
             repo=self.repo,
             rev=rev,
