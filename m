From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gnome-online-accounts: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:08:35 +0000
Message-ID: <605482.patch.d11c8e9542b6@nixpkgs.nixlore.dev>
In-Reply-To: <605482@nixpkgs.nixlore.dev>
References: <605482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605482/commits/d11c8e9542b618319d861a83eaaac8c3fb429bae
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gn/gnome-online-accounts/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-online-accounts/package.nix b/pkgs/by-name/gn/gnome-online-accounts/package.nix
index f30a4e5074c3..92eb83a44924 100644
--- a/pkgs/by-name/gn/gnome-online-accounts/package.nix
+++ b/pkgs/by-name/gn/gnome-online-accounts/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dwebdav=true"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     docbook-xsl-nons # for goa-daemon.xml
     gettext
