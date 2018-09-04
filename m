From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchFromGitLab: escape "repo" parameter
Date: Tue, 04 Sep 2018 08:01:54 +0000
Message-ID: <46027.patch.3ac455624425@nixpkgs.nixlore.dev>
In-Reply-To: <46027@nixpkgs.nixlore.dev>
References: <46027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46027/commits/3ac4556244251275d15f6444517f0dee365a7ff1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While packaging https://gitlab.freedesktop.org/xorg/lib/libxdmcp, I had 404 errors
while trying to fetch:

  src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "xorg";
     repo = "lib/libxdmcp";
     rev = "6d1aee0310001eca8f6ded9814a2a70b3a774896";
     sha256 = "0rn5xmh6391i9l69y613pjad3pzdilskr2xjfcir1vpk8wprvph3";
  };
seems like the / needs to be escaped.
---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75f595c7605a..b5e4219c5a41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -292,7 +292,8 @@ with pkgs;
     ... # For hash agility
   }@args: fetchzip ({
     inherit name;
-    url = "https://${domain}/api/v4/projects/${owner}%2F${repo}/repository/archive.tar.gz?sha=${rev}";
+    url = let escapedRepo=builtins.replaceStrings ["/"] ["%2F"] repo;
+    in "https://${domain}/api/v4/projects/${owner}%2F${escapedRepo}/repository/archive.tar.gz?sha=${rev}";
     meta.homepage = "https://${domain}/${owner}/${repo}/";
   } // removeAttrs args [ "domain" "owner" "repo" "rev" ]) // { inherit rev; };
 
