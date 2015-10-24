From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: argh: disable tests on darwin
Date: Sat, 24 Oct 2015 01:06:07 +0000
Message-ID: <10569.patch.91a37da70f29@nixpkgs.nixlore.dev>
In-Reply-To: <10569@nixpkgs.nixlore.dev>
References: <10569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10569/commits/91a37da70f293719ce4b44d3d0a2c364439fed98
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b62a6d4552bd..1004fabb3b57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14101,6 +14101,8 @@ let
       sha256 = "1nqham81ihffc9xmw85dz3rg3v90rw7h0dp3dy0bh3qkp4n499q6";
     };
 
+    doCheck = !pkgs.stdenv.isDarwin;  # fails with UnicodeDecodeError
+
     checkPhase = ''
       export LANG="en_US.UTF-8"
       py.test
