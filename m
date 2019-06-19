From: "Kai Harries" <kai.harries@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: remove --no-remote option
Date: Wed, 19 Jun 2019 16:59:00 +0000
Message-ID: <63527.patch.cead9dc48a55@nixpkgs.nixlore.dev>
In-Reply-To: <63527@nixpkgs.nixlore.dev>
References: <63527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63527/commits/cead9dc48a55bbb1127e1b557f7915771779efbd
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-no-remote` option prevents opening new tabs in an running
tor-browser session. E.g. executing `tor-browser https://example.com`
from the command line always starts a new session regardless of a
running instance

Please note, I have no clue what the original reason was to add the
option `-no-remote`. Maybe this has severe security implications, I
simply don't know.
---
 .../networking/browsers/tor-browser-bundle/default.nix           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix
index b5ceae82ac02..12c8605a6cdd 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle/default.nix
@@ -299,7 +299,6 @@ stdenv.mkDerivation rec {
       TOR_SOCKS_PORT="\''${TOR_SOCKS_PORT:-}" \
       \
       $self/firefox \
-        -no-remote \
         -profile "\$HOME/TorBrowser/Data/Browser/profile.default" \
         "\$@"
     EOF
