From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pantheon.elementary-settings-daemon: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:05:27 +0000
Message-ID: <605479.patch.e30bdd8df65d@nixpkgs.nixlore.dev>
In-Reply-To: <605479@nixpkgs.nixlore.dev>
References: <605479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605479/commits/e30bdd8df65da7082024d360dadd980273c48979
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 .../pantheon/services/elementary-settings-daemon/default.nix   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
index c94fd0ef3345..853981a6edb7 100644
--- a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-npHSj+Zq0fqWVjr5kl/C96gfziLMNOeXxCUgxFGht/s=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     gobject-introspection
