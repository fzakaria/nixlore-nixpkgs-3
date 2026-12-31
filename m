From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] common-updater/list-directory-versions: support "p1" patch levels
Date: Thu, 31 Dec 2026 11:25:56 +0000
Message-ID: <609787.patch.bb0406d6747b@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/bb0406d6747b3b7a4da6fb21f287f1cc04189112
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112556.94wAaKvLDdQRx2-b6BCCtqEdkJakHgFdw4kdQzcyhoQ@z>

These are used by sudo, openntpd, opensmtpd, xfractint, and openssh.

Signed-off-by: Anish Pallati <i@anish.land>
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
