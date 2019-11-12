From: "Demin Dmitriy" <demindf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libredirect: fix `access` return type
Date: Tue, 12 Nov 2019 01:46:08 +0000
Message-ID: <73266.patch.b6e37c31460c@nixpkgs.nixlore.dev>
In-Reply-To: <73266@nixpkgs.nixlore.dev>
References: <73266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73266/commits/b6e37c31460c44560644c366b60f1ffe64300dde
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`access` should return `int` not `int*`. Actually compiler produced
identical assembly with any of those types, so by luck it "just worked".
---
 pkgs/build-support/libredirect/libredirect.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
index 3a8b4b9d509f..d31b7551e949 100644
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -145,9 +145,9 @@ int stat(const char * path, struct stat * st)
     return __stat_real(rewrite(path, buf), st);
 }
 
-int * access(const char * path, int mode)
+int access(const char * path, int mode)
 {
-    int * (*access_real) (const char *, int mode) = dlsym(RTLD_NEXT, "access");
+    int (*access_real) (const char *, int mode) = dlsym(RTLD_NEXT, "access");
     char buf[PATH_MAX];
     return access_real(rewrite(path, buf), mode);
 }
