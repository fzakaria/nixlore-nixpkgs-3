From: "Martijn Vermaat" <martijn@vermaat.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.consul: Disable tests to unbreak
Date: Thu, 10 Nov 2016 18:10:11 +0000
Message-ID: <20315.patch.a2a0fa6657d8@nixpkgs.nixlore.dev>
In-Reply-To: <20315@nixpkgs.nixlore.dev>
References: <20315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20315/commits/a2a0fa6657d813528f61f4ea109428ff792d83ca
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63b948d798d2..43266c0b1b85 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4091,12 +4091,14 @@ in {
 
     buildInputs = with self; [ requests2 six pytest ];
 
+    # No tests distributed. https://github.com/cablehead/python-consul/issues/133
+    doCheck = false;
+
     meta = {
       description = "Python client for Consul (http://www.consul.io/)";
       homepage = https://github.com/cablehead/python-consul;
       license = licenses.mit;
       maintainers = with maintainers; [ desiderius ];
-      broken = true;
     };
   });
 
