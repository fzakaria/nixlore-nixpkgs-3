From: "desiderius" <didier@devroye.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.falcon: removes dependencies
Date: Wed, 17 Feb 2016 13:47:30 +0000
Message-ID: <13068.patch.c4e8c074f73d@nixpkgs.nixlore.dev>
In-Reply-To: <13068@nixpkgs.nixlore.dev>
References: <13068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13068/commits/c4e8c074f73d650269a874cd98c5b968d00ffdae
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies needed for the unit tests are removed because
there is a circular dependency between
testtools 2.0 and fixtures 1.3
that prevents a successful build.
---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfb92eb5b8a7..a57b804c336b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8859,7 +8859,9 @@ in modules // {
       sha256 = "10ivzk88m8nn3bqbg6xgv6yfy2dgp6yzbcvr645y93pzlash4xpj";
     };
 
-    propagatedBuildInputs = with self; [ coverage ddt nose pyyaml requests2 six testtools python_mimeparse ];
+    # The dependencies needed for the unit tests are removed because there is a circular dependency
+    # between "testtools 2.0" and "fixtures 1.3" that prevents a successful build.
+    propagatedBuildInputs = with self; [ pyyaml requests2 six python_mimeparse ];
 
     # The travis build fails since the migration from multiprocessing to threading for hosting the API under test.
     # OSError: [Errno 98] Address already in use
