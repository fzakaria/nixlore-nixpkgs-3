From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pretix: fix override on pinned stripe package
Date: Fri, 25 Dec 2026 14:24:17 +0000
Message-ID: <607235.patch.cd3fb2de577c@nixpkgs.nixlore.dev>
In-Reply-To: <607235@nixpkgs.nixlore.dev>
References: <607235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607235/commits/cd3fb2de577c2a5f6c68a92b2dd40e324a6f8bb9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 5979e38c96a6..291715a4d355 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -30,6 +30,8 @@ let
           hash = "sha256-hOXkMINaSwzU/SpXzjhTJp0ds0OREc2mtu11LjSc9KE=";
         };
 
+        postPatch = "";
+
         build-system = with self; [ setuptools ];
       };
 
