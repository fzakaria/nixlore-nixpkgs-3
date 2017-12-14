From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skypeforlinux: caution against updates to unstable versions
Date: Thu, 14 Dec 2017 21:40:23 +0000
Message-ID: <32684.patch.397e2a126267@nixpkgs.nixlore.dev>
In-Reply-To: <32684@nixpkgs.nixlore.dev>
References: <32684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32684/commits/397e2a126267cedc200ab0b08f7df525fac04e48
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/skypeforlinux/default.nix     | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index 2e60f9418561..11a1efec8abe 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -4,6 +4,8 @@
 
 let
 
+  # Please keep the version x.y.0.z and do not update to x.y.76.z because the
+  # source of the latter disappears much faster.
   version = "8.11.0.4";
 
   rpath = stdenv.lib.makeLibraryPath [
