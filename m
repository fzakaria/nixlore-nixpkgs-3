From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredirect: Add preload wrapper for stat()
Date: Mon, 12 Nov 2018 12:14:50 +0000
Message-ID: <50267.patch.488cb85b4c91@nixpkgs.nixlore.dev>
In-Reply-To: <50267@nixpkgs.nixlore.dev>
References: <50267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50267/commits/488cb85b4c91bbbb362a7a97e5cc88b2e849a995
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull request #50246 was merged a bit too quickly and it was supposed to
fix libredirect on Darwin. However it still fails on Darwin because I
was using ofborg to check Darwin builds as I don't have Apple hardware.

Providing a symbol for stat shouldn't hurt on GNU/Linux but might work
on Darwin, because it probably doesn't have __xstat*() but might have a
stat() symbol.

Signed-off-by: aszlig <aszlig@nix.build>
---
 pkgs/build-support/libredirect/libredirect.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
index d1e8f77fb1f6..ba1e6c57e12e 100644
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -119,6 +119,13 @@ int __xstat64(int ver, const char * path, struct stat64 * st)
     return __xstat64_real(ver, rewrite(path, buf), st);
 }
 
+int stat(const char * path, struct stat * st)
+{
+    int (*__stat_real) (const char *, struct stat *) = dlsym(RTLD_NEXT, "stat");
+    char buf[PATH_MAX];
+    return __stat_real(rewrite(path, buf), st);
+}
+
 int * access(const char * path, int mode)
 {
     int * (*access_real) (const char *, int mode) = dlsym(RTLD_NEXT, "access");
