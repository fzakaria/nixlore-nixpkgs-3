From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qvim: fix stdenvAdapters issue
Date: Fri, 08 Nov 2013 08:26:47 +0000
Message-ID: <1189.patch.139b10eb9376@nixpkgs.nixlore.dev>
In-Reply-To: <1189@nixpkgs.nixlore.dev>
References: <1189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1189/commits/139b10eb93768ad75b505754d46c359d29fb5f81
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30089eeb1645..9a9a531c07a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8893,6 +8893,8 @@ let
     features = "huge"; # one of  tiny, small, normal, big or huge
     lua = pkgs.lua5;
     flags = [ "python" "X11" ]; # only flag "X11" by now
+
+    inherit stdenvAdapters gccApple;
   });
 
   virtviewer = callPackage ../applications/virtualization/virt-viewer {};
