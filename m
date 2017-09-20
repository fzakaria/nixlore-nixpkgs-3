From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] celery: disable eventlet tests
Date: Wed, 20 Sep 2017 14:45:09 +0000
Message-ID: <29602.patch.d00ba8091f0a@nixpkgs.nixlore.dev>
In-Reply-To: <29602@nixpkgs.nixlore.dev>
References: <29602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29602/commits/d00ba8091f0a97e63ebdc426eb20eb95e42bba10
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eventlet cannot be imported in any tests because it fails to be imported
inside the sandboxed environment
---
 pkgs/top-level/python-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecd9e5d2a6e5..366145642dab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2606,6 +2606,13 @@ in {
     # https://github.com/celery/celery/pull/3736#issuecomment-274155454 from upstream
     patches = [ ../development/python-modules/celery/fix_endless_python3.6_loop_logger_isa.patch ];
 
+    ## importing of eventlet fails because of:
+    # _proto_tcp = socket.getprotobyname('tcp')
+    ## raises an exception in the sandbox
+    preCheck = ''
+      rm ./t/unit/concurrency/test_eventlet.py
+    '';
+
     buildInputs = with self; [ pytest case ];
     propagatedBuildInputs = with self; [ kombu billiard pytz anyjson amqp eventlet ];
 
