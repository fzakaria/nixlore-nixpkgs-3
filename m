From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] empathy: enable parallel building
Date: Mon, 28 Oct 2019 01:45:18 +0000
Message-ID: <72133.patch.e4946cf0509e@nixpkgs.nixlore.dev>
In-Reply-To: <72133@nixpkgs.nixlore.dev>
References: <72133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72133/commits/e4946cf0509eea08a4e694fd9c0815048990c01c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/empathy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-3/core/empathy/default.nix b/pkgs/desktops/gnome-3/core/empathy/default.nix
index 5e4bbf8cce17..6c45802a7754 100644
--- a/pkgs/desktops/gnome-3/core/empathy/default.nix
+++ b/pkgs/desktops/gnome-3/core/empathy/default.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
     cheese libgudev
   ];
 
+  enableParallelBuilding = true;
+
   LC_ALL = "en_US.UTF-8";
 
   passthru = {
