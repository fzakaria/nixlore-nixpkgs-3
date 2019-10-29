From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:37 +0000
Message-ID: <72244.patch.aebe3836c1d8@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/aebe3836c1d805a9fbc3ec5f717891b047f80a7c
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/nginx.org | 39 +++++++++++++++++++++++++++++++++
 doc/builders/packages/nginx.xml | 25 ---------------------
 2 files changed, 39 insertions(+), 25 deletions(-)
 create mode 100644 doc/builders/packages/nginx.org
 delete mode 100644 doc/builders/packages/nginx.xml

diff --git a/doc/builders/packages/nginx.org b/doc/builders/packages/nginx.org
new file mode 100644
index 000000000000..6b44b7bcf5d1
--- /dev/null
+++ b/doc/builders/packages/nginx.org
@@ -0,0 +1,39 @@
+* Nginx
+  :PROPERTIES:
+  :CUSTOM_ID: sec-nginx
+  :END:
+
+[[https://nginx.org/][Nginx]] is a reverse proxy and lightweight
+webserver.
+
+** ETags on static files served from the Nix store
+   :PROPERTIES:
+   :CUSTOM_ID: sec-nginx-etag
+   :END:
+
+HTTP has a couple different mechanisms for caching to prevent clients
+from having to download the same content repeatedly if a resource has
+not changed since the last time it was requested. When nginx is used as
+a server for static files, it implements the caching mechanism based on
+the
+[[https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Last-Modified][=Last-Modified=]]
+response header automatically; unfortunately, it works by using
+filesystem timestamps to determine the value of the =Last-Modified=
+header. This doesn't give the desired behavior when the file is in the
+Nix store, because all file timestamps are set to 0 (for reasons related
+to build reproducibility).
+
+Fortunately, HTTP supports an alternative (and more effective) caching
+mechanism: the
+[[https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/ETag][=ETag=]]
+response header. The value of the =ETag= header specifies some
+identifier for the particular content that the server is sending (e.g. a
+hash). When a client makes a second request for the same resource, it
+sends that value back in an =If-None-Match= header. If the ETag value is
+unchanged, then the server does not need to resend the content.
+
+As of NixOS 19.09, the nginx package in Nixpkgs is patched such that
+when nginx serves a file out of =/nix/store=, the hash in the store path
+is used as the =ETag= header in the HTTP response, thus providing proper
+caching functionality. This happens automatically; you do not need to do
+modify any configuration to get this behavior.
diff --git a/doc/builders/packages/nginx.xml b/doc/builders/packages/nginx.xml
deleted file mode 100644
index 65854ba02366..000000000000
--- a/doc/builders/packages/nginx.xml
+++ /dev/null
@@ -1,25 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-nginx">
- <title>Nginx</title>
-
- <para>
-  <link xlink:href="https://nginx.org/">Nginx</link> is a reverse proxy and lightweight webserver.
- </para>
-
- <section xml:id="sec-nginx-etag">
-  <title>ETags on static files served from the Nix store</title>
-
-  <para>
-   HTTP has a couple different mechanisms for caching to prevent clients from having to download the same content repeatedly if a resource has not changed since the last time it was requested. When nginx is used as a server for static files, it implements the caching mechanism based on the <link xlink:href="https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Last-Modified"><literal>Last-Modified</literal></link> response header automatically; unfortunately, it works by using filesystem timestamps to determine the value of the <literal>Last-Modified</literal> header. This doesn't give the desired behavior when the file is in the Nix store, because all file timestamps are set to 0 (for reasons related to build reproducibility).
-  </para>
-
-  <para>
-   Fortunately, HTTP supports an alternative (and more effective) caching mechanism: the <link xlink:href="https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/ETag"><literal>ETag</literal></link> response header. The value of the <literal>ETag</literal> header specifies some identifier for the particular content that the server is sending (e.g. a hash). When a client makes a second request for the same resource, it sends that value back in an <literal>If-None-Match</literal> header. If the ETag value is unchanged, then the server does not need to resend the content.
-  </para>
-
-  <para>
-   As of NixOS 19.09, the nginx package in Nixpkgs is patched such that when nginx serves a file out of <filename>/nix/store</filename>, the hash in the store path is used as the <literal>ETag</literal> header in the HTTP response, thus providing proper caching functionality. This happens automatically; you do not need to do modify any configuration to get this behavior.
-  </para>
- </section>
-</section>
