From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gitlab: add missing f.truncate() call to update.py script
Date: Mon, 24 Dec 2018 02:55:43 +0000
Message-ID: <52750.patch.78f336b21d1f@nixpkgs.nixlore.dev>
In-Reply-To: <52750@nixpkgs.nixlore.dev>
References: <52750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52750/commits/78f336b21d1f3b649e54f04cbf6073ef810c6c78
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when updating data.json, truncate file after reading and before writing
again, or we otherwise might end up with broken json
---
 pkgs/applications/version-management/gitlab/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
index 765f984fba5c..26dc3d39eb1b 100755
--- a/pkgs/applications/version-management/gitlab/update.py
+++ b/pkgs/applications/version-management/gitlab/update.py
@@ -115,6 +115,7 @@ def _update_data_json(filename: str, repo: GitLabRepo, rev: str, flavour: str):
             data = json.load(f)
             data[flavour] = flavour_data
             f.seek(0)
+            f.truncate()
             json.dump(data, f, indent=2)
 
 
