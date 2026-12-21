From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pantheon.granite: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:05:23 +0000
Message-ID: <605479.patch.d385476021f8@nixpkgs.nixlore.dev>
In-Reply-To: <605479@nixpkgs.nixlore.dev>
References: <605479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605479/commits/d385476021f8174bb35c3701e6a0e5acc43a5159
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/desktops/pantheon/libraries/granite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/pantheon/libraries/granite/default.nix b/pkgs/desktops/pantheon/libraries/granite/default.nix
index 77a1b1844172..07cc819dbf74 100644
--- a/pkgs/desktops/pantheon/libraries/granite/default.nix
+++ b/pkgs/desktops/pantheon/libraries/granite/default.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-WM0Wo9giVP5pkMFaPCHsMfnAP6xD71zg6QLCYV6lmkY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
     gobject-introspection
