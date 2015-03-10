From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] gevent: fix ssl patch
Date: Tue, 10 Mar 2015 04:56:38 +0000
Message-ID: <6736.patch.f7b68679a539@nixpkgs.nixlore.dev>
In-Reply-To: <6736@nixpkgs.nixlore.dev>
References: <6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6736/commits/f7b68679a5393c64b2036a196f71107b4ba97f19
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5cd76cd85ea4502215efa30cf619d8bce4103024)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/python-modules/gevent_sslwrap.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gevent_sslwrap.patch b/pkgs/development/python-modules/gevent_sslwrap.patch
index 6f104a638f07..10c61478bd6b 100644
--- a/pkgs/development/python-modules/gevent_sslwrap.patch
+++ b/pkgs/development/python-modules/gevent_sslwrap.patch
@@ -15,7 +15,7 @@ Index: b/gevent/ssl.py
 -                                            keyfile, certfile,
 -                                            cert_reqs, ssl_version, ca_certs,
 -                                            ciphers)
-+            ctx = SSLContext(ssl_version)
++            ctx = __ssl__.SSLContext(ssl_version)
 +            if keyfile or certfile:
 +                ctx.load_cert_chain(certfile, keyfile)
 +            if ca_certs:
