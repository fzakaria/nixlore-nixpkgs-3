From: "init0-lux" <init0.lux@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-npm-deps: retry interrupted response body reads
Date: Fri, 01 Jan 2027 23:11:01 +0000
Message-ID: <610349.patch.6bc3eaf355ff@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/6bc3eaf355ffea5b9cc15275820b44415411a339
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../node/prefetch-npm-deps/src/util.rs        | 32 ++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/util.rs b/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
index 6d57c91c184d..9c4d9b429a40 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/util.rs
@@ -74,6 +74,15 @@ pub fn get_url(url: &Url) -> Result<Body, anyhow::Error> {
     Ok(res.into_body())
 }
 
+fn is_retryable(err: &anyhow::Error) -> bool {
+    err.downcast_ref::<isahc::Error>()
+        .or_else(|| {
+            // Body reads wrap the transport error in an io::Error.
+            err.downcast_ref::<io::Error>()?.get_ref()?.downcast_ref()
+        })
+        .is_some_and(|e| e.is_network() || e.is_timeout())
+}
+
 pub fn get_url_body_with_retry(url: &Url) -> Result<Vec<u8>, anyhow::Error> {
     retry(ExponentialBackoff::default(), || {
         get_url(url)
@@ -84,15 +93,12 @@ pub fn get_url_body_with_retry(url: &Url) -> Result<Vec<u8>, anyhow::Error> {
 
                 Ok(buf)
             })
-            .map_err(|err| match err.downcast_ref::<isahc::Error>() {
-                Some(isahc_err) => {
-                    if isahc_err.is_network() || isahc_err.is_timeout() {
-                        backoff::Error::transient(err)
-                    } else {
-                        backoff::Error::permanent(err)
-                    }
+            .map_err(|err| {
+                if is_retryable(&err) {
+                    backoff::Error::transient(err)
+                } else {
+                    backoff::Error::permanent(err)
                 }
-                None => backoff::Error::permanent(err),
             })
     })
     .map_err(|backoff_err| match backoff_err {
@@ -112,3 +118,13 @@ pub fn make_sri_hash(path: &Path) -> Result<String, NarError> {
 
     Ok(format!("sha256-{}", BASE64.encode(&hasher.finalize())))
 }
+
+#[test]
+fn retry_body_errors_only_for_transient_isahc_failures() {
+    let network = isahc::Error::from(io::Error::from(io::ErrorKind::ConnectionReset));
+    let timeout = isahc::Error::from(io::Error::from(io::ErrorKind::TimedOut));
+
+    assert!(is_retryable(&io::Error::from(network).into()));
+    assert!(is_retryable(&io::Error::from(timeout).into()));
+    assert!(!is_retryable(&io::Error::other("unrelated").into()));
+}
