From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskell docs: add info about hoogle's --local flag to section 9.5.2.3
Date: Sat, 30 Dec 2017 22:37:57 +0000
Message-ID: <33217.patch.ae1e304a60a7@nixpkgs.nixlore.dev>
In-Reply-To: <33217@nixpkgs.nixlore.dev>
References: <33217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33217/commits/ae1e304a60a702b983fa1890e1ebcbfef96b1f61
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant section: 9.5.2.3. How to install a compiler with libraries, hoogle and documentation indexes

Since version 5 `hoogle server`s --local flag solves the problem with links from
`http:` to `file:` URIs:

    hoogle server --local -p 8080
---
 doc/languages-frameworks/haskell.section.md | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 3b8971c295bb..e5b725b1d5e2 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -337,7 +337,12 @@ Finally, you can run
 hoogle server -p 8080 --local
 ```
 and navigate to http://localhost:8080/ for your own local
-[Hoogle](https://www.haskell.org/hoogle/).
+[Hoogle](https://www.haskell.org/hoogle/). Note, however, that Firefox and
+possibly other browsers disallow navigation from `http:` to `file:` URIs for
+security reasons, which might be quite an inconvenience. Since version 5 hoogle
+server has a `--local` flag that solves the problem. For older versions see
+[this page](http://kb.mozillazine.org/Links_to_local_pages_do_not_work) for
+workarounds.
 
 ### How to build a Haskell project using Stack
 
