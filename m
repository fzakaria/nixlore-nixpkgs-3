From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] claws-mail: Fix fancy plugin, fixes #10421
Date: Sun, 13 Dec 2015 15:37:02 +0000
Message-ID: <11680.patch.65d8af5af257@nixpkgs.nixlore.dev>
In-Reply-To: <11680@nixpkgs.nixlore.dev>
References: <11680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11680/commits/65d8af5af257ba635113740bf0a1820df9827ab4
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the fancy plugin displaying HTML mails as text as suggested
by @wedens.
---
 .../networking/mailreaders/claws-mail/default.nix             | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index beb21546c0c9..8f2c5cf8c46b 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -95,6 +95,10 @@ stdenv.mkDerivation {
   wrapPrefixVariables = [ "GIO_EXTRA_MODULES" ];
   GIO_EXTRA_MODULES = "${glib_networking}/lib/gio/modules";
 
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared_mime_info}/share")
+  '';
+
   postInstall = ''
     mkdir -p $out/share/applications
     cp claws-mail.desktop $out/share/applications
