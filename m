From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] notmuch: stop trying to patch gpg paths in emacs/notmuch-crypto.el
Date: Wed, 10 Jan 2018 01:12:35 +0000
Message-ID: <33680.patch.bb319eded6b3@nixpkgs.nixlore.dev>
In-Reply-To: <33680@nixpkgs.nixlore.dev>
References: <33680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33680/commits/bb319eded6b3632f322317a1740fdd62fd96d708
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed upstream in f0d06c8ca3fce15c9e264445485bd93a6de8d25e, by
using epg-gpg-program instead of `(call-process epg-gpg-program …)` as
before.
---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 2e394c4eb4f9..7c074ffbbf9b 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -47,8 +47,7 @@ stdenv.mkDerivation rec {
 
     for src in \
       util/crypto.c \
-      notmuch-config.c \
-      emacs/notmuch-crypto.el
+      notmuch-config.c
     do
       substituteInPlace "$src" \
         --replace \"gpg\" \"${gnupg}/bin/gpg\"
