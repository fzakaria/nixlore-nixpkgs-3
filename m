From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: mention runtime.GOROOT as reason for allowGoReference
Date: Wed, 30 Dec 2026 21:09:14 +0000
Message-ID: <609574.patch.c6feeca23633@nixpkgs.nixlore.dev>
In-Reply-To: <609574@nixpkgs.nixlore.dev>
References: <609574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609574/commits/c6feeca236332d80d1aa5973853562459c9601fe
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/go.section.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 565884597553..871d799e5be3 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -183,7 +183,9 @@ Defaults to `true`.
 
 ### `allowGoReference` {#var-go-allowGoReference}
 
-Whether the build result should be allowed to contain references to the Go tool chain. This might be needed for programs that are coupled with the compiler, but shouldn't be set without a good reason.
+Whether the build result should be allowed to contain references to the Go toolchain.
+This might be needed for programs that are coupled with the compiler, or which rely on the deprecated `runtime.GOROOT()`.
+Because this requires users to download the entire toolchain to use the package, it should be avoided when reasonable.
 
 Defaults to `false`
 
