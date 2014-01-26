From: "Andraz Brodnik" <brodul@brodul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable support for speechd in mumble .
Date: Sun, 26 Jan 2014 21:29:53 +0000
Message-ID: <1606.patch.1fbd569be9a2@nixpkgs.nixlore.dev>
In-Reply-To: <1606@nixpkgs.nixlore.dev>
References: <1606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1606/commits/1fbd569be9a2852666995bbdbd0e4c57b5478d44
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am experiencing issues with mumble.
The problem is that when I start mumble the speech-dispatcher starts
speaking/playing that it can't load the modules. This makes mumble unusable
because I want to talk to people.

The problem is that mumble automagicaly loads the speech dispatcher. Which is
responsible for the text to speech if a user sends a text message. Disabling
text to speech in mumble does not help because speech dispatcher is
initialized before that.

The issue to the core problem is to fix speech dispatcher and build it with at
least one of the modules. See #1287
---
 pkgs/applications/networking/mumble/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 8ed7c8d64d4d..0a68ccd18176 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -17,11 +17,15 @@ stdenv.mkDerivation rec {
     patch -p1 < ${ ./mumble-jack-support.patch }
   '';
 
+  # The speechd is disabled because of the issues in speech dispatcher
+  # https://github.com/NixOS/nixpkgs/issues/1287
+
   configurePhase = ''
     qmake CONFIG+=no-g15 CONFIG+=no-update CONFIG+=no-server \
       CONFIG+=no-embed-qt-translations CONFIG+=packaged \
       CONFIG+=bundled-celt CONFIG+=no-bundled-opus \
-      CONFIG+=no-bundled-speex
+      CONFIG+=no-bundled-speex \
+      CONFIG+=no-speechd
   '' 
   + stdenv.lib.optionalString jackSupport ''
     CONFIG+=no-oss CONFIG+=no-alsa CONFIG+=jackaudio
