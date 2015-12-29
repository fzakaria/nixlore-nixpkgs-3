From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Disable Go-version-specific net packages to avoid accidental builds and dependencies.
Date: Tue, 29 Dec 2015 08:35:55 +0000
Message-ID: <12013.patch.94102eaa417d@nixpkgs.nixlore.dev>
In-Reply-To: <12013@nixpkgs.nixlore.dev>
References: <12013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12013/commits/94102eaa417d6eada115277e900ee280910a6f18
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 289098410d80..f480fb756e7f 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -70,6 +70,7 @@ let
       "github.com/golang/net"
     ];
     propagatedBuildInputs = [ text crypto ];
+    disabled = isGo14;
   };
 
   net_go14 = buildFromGitHub {
@@ -85,6 +86,7 @@ let
       "github.com/golang/net"
     ];
     propagatedBuildInputs = [ text ];
+    disabled = !isGo14;
   };
 
   net = if isGo14 then net_go14 else net_go15;
