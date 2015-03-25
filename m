From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nano: add option to do tiny build
Date: Wed, 25 Mar 2015 23:03:24 +0000
Message-ID: <6986.patch.cf74e8305799@nixpkgs.nixlore.dev>
In-Reply-To: <6986@nixpkgs.nixlore.dev>
References: <6986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6986/commits/cf74e83057999ef669b79aea687d5c28bf4e445a
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling tiny build reduces the binary to 107K on my system
(more than 50% size reduction).
---
 pkgs/applications/editors/nano/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
index 1c0238451995..84c1a79591bc 100644
--- a/pkgs/applications/editors/nano/default.nix
+++ b/pkgs/applications/editors/nano/default.nix
@@ -2,6 +2,7 @@
 , ncurses
 , gettext ? null
 , enableNls ? false
+, enableTiny ? false
 }:
 
 assert enableNls -> (gettext != null);
@@ -19,6 +20,7 @@ stdenv.mkDerivation rec {
   configureFlags = ''
     --sysconfdir=/etc
     ${optionalString (!enableNls) "--disable-nls"}
+    ${optionalString enableTiny "--enable-tiny"}
   '';
 
   meta = {
