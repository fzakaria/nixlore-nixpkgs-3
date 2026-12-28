From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] common-updater/list-directory-versions: support "p1" patch levels
Date: Mon, 28 Dec 2026 23:21:39 +0000
Message-ID: <608718.patch.8c92cc78425a@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/8c92cc78425a178051e0fc4e38bcccfb09acd61c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232139.Fth0BBwEm3eM7HL7m-K5oejeBjCIoFt-ymuYVieDHZ4@z>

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
