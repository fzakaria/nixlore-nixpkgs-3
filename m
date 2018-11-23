From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] update.py: lazy workaround for wrong meta.position on go packages
Date: Fri, 23 Nov 2018 17:09:32 +0000
Message-ID: <50962.patch.2f2dce92f2ad@nixpkgs.nixlore.dev>
In-Reply-To: <50962@nixpkgs.nixlore.dev>
References: <50962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50962/commits/2f2dce92f2ad2d0e9edc8f264fb07ee79e49a3b9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitlab/update.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
index 02b173cc285c..765f984fba5c 100755
--- a/pkgs/applications/version-management/gitlab/update.py
+++ b/pkgs/applications/version-management/gitlab/update.py
@@ -193,7 +193,13 @@ def update_gitaly():
             f.write(r.get_file(f"ruby/{fn}", f"v{gitaly_server_version}"))
 
     subprocess.check_output(['bundix'], cwd=rubyenv_dir)
-    _call_update_source_version('gitaly', gitaly_server_version)
+    # currently broken, as `gitaly.meta.position` returns
+    # pkgs/development/go-modules/generic/default.nix
+    # so update-source-version doesn't know where to update hashes
+    # _call_update_source_version('gitaly', gitaly_server_version)
+    gitaly_hash = r.get_git_hash(f"v{gitaly_server_version}")
+    click.echo(f"Please update gitaly/default.nix to version {gitaly_server_version} and hash {gitaly_hash}")
+
 
 
 @cli.command('update-gitlab-shell')
