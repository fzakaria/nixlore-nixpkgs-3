From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythonPackages.alot: disable alot on python3 ...
Date: Sun, 20 Nov 2016 17:02:31 +0000
Message-ID: <20578.patch.3d4f719391a0@nixpkgs.nixlore.dev>
In-Reply-To: <20578@nixpkgs.nixlore.dev>
References: <20578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20578/commits/3d4f719391a0b8e77842c8a7bb4d57b188e900ff
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... since upstream is only testing it on python2 and 0.3.7 release is
currently broken on python3
---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 341f5192dc61..90410256d480 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -767,6 +767,8 @@ in {
     rev = "0.3.7";
     name = "alot-${rev}";
 
+    disabled = isPy3k;
+
     src = pkgs.fetchFromGitHub {
       owner = "pazz";
       repo = "alot";
