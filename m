From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python-testtools: make tests optional
Date: Sun, 30 Aug 2015 09:47:26 +0000
Message-ID: <9549.patch.5b83af167399@nixpkgs.nixlore.dev>
In-Reply-To: <9549@nixpkgs.nixlore.dev>
References: <9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9549/commits/5b83af1673997bb67728dcaeb8cafe815f72d6de
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 164bc95fade4..8cbc648e2f17 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14105,8 +14105,9 @@ let
       url = "https://pypi.python.org/packages/source/t/testtools/${name}.tar.gz";
       sha256 = "15yxz8d70iy1b1x6gd7spvblq0mjxjardl4vnaqasxafzc069zca";
     };
-
-    buildInputs = with self; [ pbr ];
+    doCheck = false;
+    buildInputs = with self; [ pbr ] ++
+      stdenv.lib.optional doCheck [ traceback2 unittest2 ];
     propagatedBuildInputs = with self; [ self.python_mimeparse self.extras lxml ];
 
     meta = {
