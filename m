From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitlbee: disable gcov
Date: Mon, 01 Oct 2018 17:27:18 +0000
Message-ID: <47603.patch.14cc9a2f0fb5@nixpkgs.nixlore.dev>
In-Reply-To: <47603@nixpkgs.nixlore.dev>
References: <47603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47603/commits/14cc9a2f0fb513129c741905bf85bfac01b1d56f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code coverage reports is not useful at all for users.
This is a feature for developer.
---
 .../networking/instant-messengers/bitlbee/default.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee/default.nix
index 2ed7fbcee3b5..4aa04806e61c 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
     ++ optional enableLibPurple pidgin;
 
   configureFlags = [
-    "--gcov=1"
     "--otr=1"
     "--ssl=gnutls"
     "--pidfile=/var/lib/bitlbee/bitlbee.pid"
