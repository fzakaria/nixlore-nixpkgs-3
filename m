From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredirect: fix build on darwin
Date: Fri, 24 Jan 2020 01:59:20 +0000
Message-ID: <78399.patch.c3ccac15eb0a@nixpkgs.nixlore.dev>
In-Reply-To: <78399@nixpkgs.nixlore.dev>
References: <78399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78399/commits/c3ccac15eb0afb1730e995748167d5e34038ccdb
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build failure on darwin due to absence of `O_TMPFILE`.
---
 pkgs/build-support/libredirect/libredirect.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
index d31b7551e949..e7f74c736ab0 100644
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -61,7 +61,11 @@ static const char * rewrite(const char * path, char * buf)
 
 static int open_needs_mode(int flags)
 {
+#ifdef O_TMPFILE
     return (flags & O_CREAT) || (flags & O_TMPFILE) == O_TMPFILE;
+#else
+    return flags & O_CREAT;
+#endif
 }
 
 /* The following set of Glibc library functions is very incomplete -
