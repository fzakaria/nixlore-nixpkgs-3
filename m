From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/39] evolutiondataserver parallel building
Date: Thu, 29 Sep 2016 14:53:18 +0000
Message-ID: <19081.patch.e667a3ab748e@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081/commits/e667a3ab748e645f337a1ab5c274de59ba07d88d
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/3.22/core/evolution-data-server/default.nix         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-3/3.22/core/evolution-data-server/default.nix b/pkgs/desktops/gnome-3/3.22/core/evolution-data-server/default.nix
index 6b13b726296e..b67795ea59c1 100644
--- a/pkgs/desktops/gnome-3/3.22/core/evolution-data-server/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/core/evolution-data-server/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--disable-uoa" "--disable-google-auth" ]
                    ++ stdenv.lib.optional valaSupport "--enable-vala-bindings";
 
+  enableParallelBuilding = true;
+
   preFixup = ''
     for f in "$out/libexec/"*; do
       wrapProgram "$f" --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
