From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cc-wrapper: expand-response-params: fix parsing of quotes that are quoted and escaped
Date: Thu, 29 Jun 2017 21:00:33 +0000
Message-ID: <26974.patch.aad0ebb19454@nixpkgs.nixlore.dev>
In-Reply-To: <26974@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974/commits/aad0ebb19454227bcca81f4856c9f5f2fe55fa2b
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/expand-response-params.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/expand-response-params.c b/pkgs/build-support/cc-wrapper/expand-response-params.c
index ca4ba65ec45b..05b9c62b1e8d 100644
--- a/pkgs/build-support/cc-wrapper/expand-response-params.c
+++ b/pkgs/build-support/cc-wrapper/expand-response-params.c
@@ -62,7 +62,7 @@ void expandArg(String *arg) {
             expandArg(arg);
             resize(arg, 0);
         } else if (cur == unq_esc || cur == sq_esc || cur == dq_esc ||
-                   cur == outside ? next == unq : cur == next) {
+                   (cur == outside ? next == unq : cur == next)) {
             char s = c;
             append(arg, &s, 1);
         }
