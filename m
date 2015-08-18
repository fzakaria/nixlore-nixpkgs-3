From: "Martin Klepsch" <martinklepsch@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin support for password-store
Date: Tue, 18 Aug 2015 23:01:17 +0000
Message-ID: <9330.patch.9da10b5f167c@nixpkgs.nixlore.dev>
In-Reply-To: <9330@nixpkgs.nixlore.dev>
References: <9330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9330/commits/9da10b5f167ce9efdfa154d5eecd580427df799e
X-GitHub-Login: martinklepsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index 0480962fb966..6b15b8053ed8 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -2,8 +2,7 @@
 , coreutils, gnused, getopt, pwgen, git, tree, gnupg, which
 , makeWrapper
 
-, xclip ? null, xdotool ? null, dmenu ? null
-, x11Support ? true
+, x11Support ? if stdenv.isDarwin then false else true, xclip, xdotool, dmenu
 }:
 
 assert x11Support -> xclip != null
