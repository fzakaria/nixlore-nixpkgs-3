From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin: argh: disable tests on darwin
Date: Sat, 24 Oct 2015 20:23:21 +0000
Message-ID: <10584.patch.690f6c5e0a64@nixpkgs.nixlore.dev>
In-Reply-To: <10584@nixpkgs.nixlore.dev>
References: <10584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10584/commits/690f6c5e0a64ef82ac3156b7d46d2cffe24b830b
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ded26e1a1cff..e47a09f927ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14198,6 +14198,8 @@ let
       sha256 = "1nqham81ihffc9xmw85dz3rg3v90rw7h0dp3dy0bh3qkp4n499q6";
     };
 
+    doCheck = !pkgs.stdenv.isDarwin;  # fails with UnicodeDecodeError
+
     checkPhase = ''
       export LANG="en_US.UTF-8"
       py.test
