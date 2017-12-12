From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/39] oslo-vmware: unpin eventlet
Date: Tue, 12 Dec 2017 15:17:58 +0000
Message-ID: <32602.patch.d2e6bb685d43@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/d2e6bb685d434db0ad2432d6dec808dd60e193c7
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-vmware/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/oslo-vmware/default.nix b/pkgs/development/python-modules/oslo-vmware/default.nix
index fce6252f6efb..f001113e9cdf 100644
--- a/pkgs/development/python-modules/oslo-vmware/default.nix
+++ b/pkgs/development/python-modules/oslo-vmware/default.nix
@@ -38,7 +38,8 @@ buildPythonPackage rec {
   '';
 
   postPatch = ''
-
+    # remove eventlet pinning for new version
+    sed -i 's/^\(eventlet\).*/\1/' requirements.txt
     sed -i 's@python@${python.interpreter}@' .testr.conf
     '';
 
