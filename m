From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] music-assistant: correct some dependencies
Date: Wed, 23 Dec 2026 21:52:55 +0000
Message-ID: <606664.patch.728858ada084@nixpkgs.nixlore.dev>
In-Reply-To: <606664@nixpkgs.nixlore.dev>
References: <606664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606664/commits/728858ada0843be778d6a9a2f8776ebae4731af0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223215255.vaf2xRUQIeoisuwS0CejQFKtrLekqLT8eh3zli3fjxE@z>

---
 pkgs/by-name/mu/music-assistant/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 8ddfd9f7cddb..2c02d938359b 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -170,6 +170,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       defusedxml
       getmac
       gql
+      hass-client
       ifaddr
       librosa
       markdownify
@@ -187,17 +188,15 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       propcache
       pyjwt
       python-slugify
+      scipy
       shortuuid
+      soundfile
       torch
       torchaudio
       unidecode
       uv
       xmltodict
       zeroconf
-
-      # Used in music_assistant/controllers/webserver/helpers/auth_providers.py
-      # but somehow not part of pyproject.toml
-      hass-client
     ]
     ++ gql.optional-dependencies.all
     ++ pyjwt.optional-dependencies.crypto;
@@ -259,6 +258,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "soundcloud"
       "spotify"
       "squeezelite"
+      "storytel"
       "tidal"
       "vban_receiver"
       "wiim"
