From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:20 +0000
Message-ID: <47856.patch.6c1891ee4fa8@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/6c1891ee4fa8bcc568eb6b3ef66c62162ad1fee1
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/longview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/longview/default.nix b/pkgs/servers/monitoring/longview/default.nix
index 45e380379d2f..e2a25de2ef3d 100644
--- a/pkgs/servers/monitoring/longview/default.nix
+++ b/pkgs/servers/monitoring/longview/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   # Read all configuration from /run/longview
   postPatch = ''
     substituteInPlace Linode/Longview/Util.pm \
-        --replace /var/run/longview.pid /run/longview/longview.pid \
+        --replace /run/longview.pid /run/longview/longview.pid \
         --replace /etc/linode /run/longview
     substituteInPlace Linode/Longview.pl \
         --replace /etc/linode /run/longview
