From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wrapFirefox: accept extraPlugins and extraNativeMessagingHosts
Date: Thu, 16 Nov 2017 16:14:05 +0000
Message-ID: <31743.patch.a49086c19dfc@nixpkgs.nixlore.dev>
In-Reply-To: <31743@nixpkgs.nixlore.dev>
References: <31743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31743/commits/a49086c19dfc2d632bad50d3d9fa0ffc77273f31
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index e0e0d700e741..7f9d735c1638 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -24,6 +24,8 @@ let
       (lib.toUpper (lib.substring 0 1 browserName) + lib.substring 1 (-1) browserName)
     , nameSuffix ? ""
     , icon ? browserName
+    , extraPlugins ? []
+    , extraNativeMessagingHosts ? []
     }:
 
     let
@@ -50,9 +52,11 @@ let
           ++ lib.optional (cfg.enableAdobeReader or false) adobe-reader
           ++ lib.optional (cfg.enableEsteid or false) esteidfirefoxplugin
           ++ lib.optional (cfg.enableVLC or false) vlc_npapi
+          ++ extraPlugins
         );
       nativeMessagingHosts =
         ([ ]
+          ++ extraNativeMessagingHosts
         );
       libs = (if ffmpegSupport then [ ffmpeg ] else with gst_all; [ gstreamer gst-plugins-base ])
             ++ lib.optional gssSupport kerberos
