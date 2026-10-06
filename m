From: "zibao" <zibaone@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kodiPackages.sendtokodi: 0.10.3 -> 0.11.3
Date: Tue, 06 Oct 2026 18:47:15 +0000
Message-ID: <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970/commits/acffd993114825cbc6bf37821d384ba540b3a4a9
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006184715.YwgoloaieX8crf-_Pswvs7OXqK7bhp89H1koRIP2USA@z>

Four upstream releases since 0.10.3: persistent playback history, downloads from history, DASH codec filtering, SponsorBlock service and the codec-selection setting. No new runtime dependencies; addon.xml requirements are unchanged. The system yt-dlp/Deno wiring and setting overrides still apply (ytdlp_source/deno_autodownload unchanged).

Upstream tests: 469 passed, 1 skipped. x86_64-linux build passes.

Assisted-by: Hermes Agent (DeepSeek V4.1 Flash)
---
 pkgs/applications/video/kodi/addons/sendtokodi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
index 3dc02038a227..22068bc2f2d2 100644
--- a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
+++ b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
@@ -49,13 +49,13 @@ in
 buildKodiAddon rec {
   pname = "sendtokodi";
   namespace = "plugin.video.sendtokodi";
-  version = "0.10.3";
+  version = "0.11.3";
 
   src = fetchFromGitHub {
     owner = "firsttris";
     repo = "plugin.video.sendtokodi";
     tag = "v${version}";
-    hash = "sha256-LCXeAgQ53FeNn5Z7iJJgDk4EsIedCgOFkrGREPIhi1o=";
+    hash = "sha256-CzA1TUNJygf+/hh7MLwLbneRWG/BEB8jwfP+HOy/Wwc=";
   };
 
   nativeBuildInputs = [ yq-go ];
