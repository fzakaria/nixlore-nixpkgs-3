From: "Daniel Fox Franke" <dfoxfranke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.gevent: works just fine on Darwin
Date: Sat, 29 Aug 2015 01:31:36 +0000
Message-ID: <9505.patch.db3bca607f8c@nixpkgs.nixlore.dev>
In-Reply-To: <9505@nixpkgs.nixlore.dev>
References: <9505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9505/commits/db3bca607f8ca1c924aadbb879295bea1cd3951d
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a transitive build dependency of mercurial. With this
fix, mercurial now builds on Darwin without requiring `allowBroken =
true`.
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 759d464d9aec..1cb7db6a6a54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6241,7 +6241,7 @@ let
       description = "Coroutine-based networking library";
       homepage = http://www.gevent.org/;
       license = licenses.mit;
-      platforms = platforms.linux;
+      platforms = platforms.unix;
       maintainers = with maintainers; [ bjornfor ];
     };
   };
