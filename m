From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: fix the drmSupport option
Date: Sat, 01 Jul 2017 23:18:45 +0000
Message-ID: <27025.patch.42464f64f729@nixpkgs.nixlore.dev>
In-Reply-To: <27025@nixpkgs.nixlore.dev>
References: <27025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27025/commits/42464f64f7292e1e17b8a6a74d87770016ac08e8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point the config flag must have changed from --enable-eme to
--enable-eme=widevine, so it was having no effect.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 4fe89a403de9..7c9ffc0f4784 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -153,7 +153,7 @@ stdenv.mkDerivation (rec {
   ++ lib.optional googleAPISupport "--with-google-api-keyfile=ga"
   ++ flag crashreporterSupport "crashreporter"
   ++ flag safeBrowsingSupport "safe-browsing"
-  ++ flag drmSupport "eme"
+  ++ lib.optional drmSupport "--enable-eme=widevine"
 
   ++ (if debugBuild then [ "--enable-debug" "--enable-profiling" ]
                     else [ "--disable-debug" "--enable-release"
