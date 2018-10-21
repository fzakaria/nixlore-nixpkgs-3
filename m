From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex: include Plex Commercial Skipper binary
Date: Sun, 21 Oct 2018 03:52:35 +0000
Message-ID: <48767.patch.14ec5af56a27@nixpkgs.nixlore.dev>
In-Reply-To: <48767@nixpkgs.nixlore.dev>
References: <48767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48767/commits/14ec5af56a27fabe31f7c28a00b23fd058e4b999
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new binary appeared somewhere around version 1.13.5, I think.
---
 pkgs/servers/plex/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index f0f89c3f0fa0..b562df681a06 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -37,6 +37,7 @@ in stdenv.mkDerivation rec {
     # Now we need to patch up the executables and libraries to work on Nix.
     # Side note: PLEASE don't put spaces in your binary names. This is stupid.
     for bin in "Plex Media Server"              \
+               "Plex Commercial Skipper"        \
                "Plex DLNA Server"               \
                "Plex Media Scanner"             \
                "Plex Relay"                     \
