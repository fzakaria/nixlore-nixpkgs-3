From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] improve obs-v4l2sink
Date: Wed, 22 Apr 2020 07:13:00 +0000
Message-ID: <85690.c617595952@nixpkgs.nixlore.dev>
In-Reply-To: <85690@nixpkgs.nixlore.dev>
References: <85690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85690#issuecomment-617595952
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Mentioned in IRC, but just for continuity's sake, including here.)

I applied this patch which made the directory structure back to what home-manager expects (and what other plugins tend to follow):

```diff
diff --git a/pkgs/applications/video/obs-studio/v4l2sink.nix b/pkgs/applications/video/obs-studio/v4l2sink.nix
index 29479a33a1b..eddb7928d85 100644
--- a/pkgs/applications/video/obs-studio/v4l2sink.nix
+++ b/pkgs/applications/video/obs-studio/v4l2sink.nix
@@ -35,8 +35,8 @@ stdenv.mkDerivation rec {
   }.${stdenv.targetPlatform.system} or (throw "Unsupported system: ${stdenv.targetPlatform.system}");
 
   postInstall = ''
-    mkdir -p $out/$pluginPath
-    ln -s $out/lib/obs-plugins/v4l2sink.so $out/$pluginPath
+    mkdir -p $out/share/obs/obs-plugins/v4l2sink/$pluginPath
+    ln -s $out/lib/obs-plugins/v4l2sink.so $out/share/obs/obs-plugins/v4l2sink/$pluginPath
   '';
 
   meta = with lib; {

```
