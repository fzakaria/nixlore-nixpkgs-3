From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] common-updater/list-directory-versions: support "p1" patch levels
Date: Wed, 30 Dec 2026 06:41:53 +0000
Message-ID: <609315.patch.e8d4179ecc14@nixpkgs.nixlore.dev>
In-Reply-To: <609315@nixpkgs.nixlore.dev>
References: <609315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609315/commits/e8d4179ecc14b4196f4ab93b1d495e4c70499265
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are used by sudo, openntpd, opensmtpd, xfractint, and openssh.

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit bb0406d6747b3b7a4da6fb21f287f1cc04189112)
---
 pkgs/common-updater/scripts/list-directory-versions | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
index 99f6f7dabadb..2b8e34460304 100755
--- a/pkgs/common-updater/scripts/list-directory-versions
+++ b/pkgs/common-updater/scripts/list-directory-versions
@@ -62,7 +62,7 @@ if __name__ == "__main__":
         link_url = link.get("href", None)
         if link_url is not None:
             match = re.fullmatch(
-                rf"(.*/)?{args.pname}[-_]({args.rev_prefix or ""}[\d.]+?(-[\d\w.-]+?)?)(\.tar)?(\.[^.]*)",
+                rf"(.*/)?{args.pname}[-_]({args.rev_prefix or ""}[\d.]+?(?:p\d+)?(-[\d\w.-]+?)?)(\.tar)?(\.[^.]*)",
                 link_url
             )
             if match:
