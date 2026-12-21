From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pantheon.granite7: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:05:24 +0000
Message-ID: <605479.patch.074210b88d32@nixpkgs.nixlore.dev>
In-Reply-To: <605479@nixpkgs.nixlore.dev>
References: <605479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605479/commits/074210b88d32ed9a9e8cac9a5e6f6e97147d5b94
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/desktops/pantheon/libraries/granite/7/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/pantheon/libraries/granite/7/default.nix b/pkgs/desktops/pantheon/libraries/granite/7/default.nix
index 42fdfce18f9b..50df316dd1d9 100644
--- a/pkgs/desktops/pantheon/libraries/granite/7/default.nix
+++ b/pkgs/desktops/pantheon/libraries/granite/7/default.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-Hk5EiTMsSOg2eQQCbILDoibcmfS+4N//4go6rc06Qwc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
     gobject-introspection
