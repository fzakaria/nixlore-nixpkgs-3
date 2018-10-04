From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/83] tree-wide: /var/run -> /run
Date: Thu, 04 Oct 2018 07:17:10 +0000
Message-ID: <47856.patch.f730fc8c31ba@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856/commits/f730fc8c31ba7a28778c58f87ade6a50a7a3495c
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xterm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/xterm/default.nix b/pkgs/applications/misc/xterm/default.nix
index 292e4e5ba38b..7552946c5b97 100644
--- a/pkgs/applications/misc/xterm/default.nix
+++ b/pkgs/applications/misc/xterm/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   NIX_LDFLAGS = "-lXmu -lXt -lICE -lX11 -lfontconfig";
 
   # Hack to get xterm built with the feature of releasing a possible setgid of 'utmp',
-  # decided by the sysadmin to allow the xterm reporting to /var/run/utmp
+  # decided by the sysadmin to allow the xterm reporting to /run/utmp
   # If we used the configure option, that would have affected the xterm installation,
   # (setgid with the given group set), and at build time the environment even doesn't have
   # groups, and the builder will end up removing any setgid.
