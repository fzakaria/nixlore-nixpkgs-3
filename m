From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc/fetchers: document fetchgit's `postCheckout`
Date: Mon, 30 Nov 2026 16:43:31 +0000
Message-ID: <595660.patch.460abe522f25@nixpkgs.nixlore.dev>
In-Reply-To: <595660@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660/commits/460abe522f257b7308756ebfde6ff7af9eed7ea4
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130164331.KJ1ssjMLMvLbSbIZqmGaf-UaHFBOpmFRksJnxj4dCdg@z>

---
 doc/build-helpers/fetchers.chapter.md | 24 +++++++++++++++++++++++-
 doc/redirects.json                    |  3 +++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index ec6e0c7da906..cfe0ce83105c 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -788,9 +788,29 @@ Additionally, the following optional arguments can be given:
 : Shell code to be executed before the repository has been fetched, to allow
   changing the environment the fetcher runs in.
 
+*`postCheckout`* (String)
+
+: Shell code executed after the repository has been cloned successfully, but before any `.git` directories are deleted.
+
+  ::: {.example #ex-fetchgit-postCheckout}
+
+  # Use `postCheckout` to store version information:
+
+  ```nix
+  fetchgit {
+    url = "https://...";
+    rev = "...";
+    postCheckout = ''
+      git -C "$out" rev-parse HEAD >"$out"/commit
+    '';
+    hash = "sha256-...";
+  }
+  ```
+  :::
+
 *`postFetch`* (String)
 
-: Shell code executed after the repository has been fetched successfully.
+: Shell code executed after the repository has been fetched successfully and immediately before the output hash is calculated.
   This can do things like check or transform the file.
 
 *`leaveDotGit`* (Boolean)
@@ -800,6 +820,8 @@ Additionally, the following optional arguments can be given:
   Be warned though that the git repository format is not stable and this flag is therefore not suitable for actual use by itself.
   Only use this for testing purposes or in conjunction with removing the `.git` directory in `postFetch`.
 
+  If you need to run `git` commands or otherwise access data in `.git` directories, prefer to do so using the `postCheckout` hook, which runs before these directories are deleted.
+
 *`deepClone`* (Boolean)
 
 : Clone the entire repository as opposed to just creating a shallow clone.
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..65a3ab07ac93 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2170,6 +2170,9 @@
   "fetchgit": [
     "index.html#fetchgit"
   ],
+  "ex-fetchgit-postCheckout": [
+    "index.html#ex-fetchgit-postCheckout"
+  ],
   "ex-fetchgit-sparseCheckout": [
     "index.html#ex-fetchgit-sparseCheckout"
   ],
