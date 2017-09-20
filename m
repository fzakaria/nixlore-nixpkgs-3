From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] celery: fix eventlet tests
Date: Wed, 20 Sep 2017 14:45:11 +0000
Message-ID: <29602.patch.1b628fb02322@nixpkgs.nixlore.dev>
In-Reply-To: <29602@nixpkgs.nixlore.dev>
References: <29602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29602/commits/1b628fb02322f1cf6ada397361e19fde55834f85
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2f5fc934d5f..efd5e6d90398 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2606,11 +2606,13 @@ in {
     # https://github.com/celery/celery/pull/3736#issuecomment-274155454 from upstream
     patches = [ ../development/python-modules/celery/fix_endless_python3.6_loop_logger_isa.patch ];
 
-    ## importing of eventlet fails because of:
-    # _proto_tcp = socket.getprotobyname('tcp')
-    ## raises an exception in the sandbox
+    # make /etc/protocols accessible to fix socket.getprotobyname('tcp') in sandbox
     preCheck = ''
-      rm ./t/unit/concurrency/test_eventlet.py
+      export NIX_REDIRECTS=/etc/protocols=${pkgs.iana-etc}/etc/protocols \
+        LD_PRELOAD=${pkgs.libredirect}/lib/libredirect.so
+    '';
+    postCheck = ''
+      unset NIX_REDIRECTS LD_PRELOAD
     '';
 
     buildInputs = with self; [ pytest case ];
