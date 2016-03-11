From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] betamax: fix test dependencies in Python 3.5
Date: Fri, 11 Mar 2016 12:07:17 +0000
Message-ID: <13835.patch.508d2889343a@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/508d2889343a63414233733ef22088f6e29ddc4d
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 392b4af4c565..38627bc0e48e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1676,6 +1676,7 @@ in modules // {
     };
 
     propagatedBuildInputs = [ self.requests2 ];
+    buildInputs = optionals isPy35 [ self.pytest ];
 
     meta = with stdenv.lib; {
       homepage = https://betamax.readthedocs.org/en/latest/;
