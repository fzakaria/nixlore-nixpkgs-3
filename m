From: "Clemens Fruhwirth" <clemens@endorphin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvfs: Fix-up paths to gio binary
Date: Mon, 22 Oct 2018 13:36:39 +0000
Message-ID: <48827.patch.c00f5672d7ba@nixpkgs.nixlore.dev>
In-Reply-To: <48827@nixpkgs.nixlore.dev>
References: <48827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48827/commits/c00f5672d7ba81539a90de212da6907bd5f6a45a
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gvfs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
index 86cbd01a6026..ce4fa8b064cb 100644
--- a/pkgs/development/libraries/gvfs/default.nix
+++ b/pkgs/development/libraries/gvfs/default.nix
@@ -82,6 +82,9 @@ stdenv.mkDerivation rec {
   doInstallCheck = doCheck;
 
   preFixup = ''
+    for f in $out/bin/*; do
+       substituteInPlace $f --replace 'exec $replacement' 'exec ${glib.dev}/bin/$replacement'
+    done
     for f in $out/libexec/*; do
       wrapProgram $f \
         ${stdenv.lib.optionalString gnomeSupport "--prefix GIO_EXTRA_MODULES : \"${stdenv.lib.getLib gnome.dconf}/lib/gio/modules\""} \
