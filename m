From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lollypop broken with `Namespace Gtk not available`
Date: Tue, 17 Dec 2019 23:58:25 +0000
Message-ID: <75844.c566803285@nixpkgs.nixlore.dev>
In-Reply-To: <75844@nixpkgs.nixlore.dev>
References: <75844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75844#issuecomment-566803285
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This suggested patch does not work: 
```patch
diff --git a/pkgs/applications/audio/lollypop/default.nix b/pkgs/applications/audio/lollypop/default.nix
index 2d2062696d7..93194f6bf67 100644
--- a/pkgs/applications/audio/lollypop/default.nix
+++ b/pkgs/applications/audio/lollypop/default.nix
@@ -80,7 +80,9 @@ python3.pkgs.buildPythonApplication rec  {
   dontWrapGApps = true;
 
   preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    # TODO: A bug in python wrapper
+    # see https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357656916
+    local -a makeWrapperArgs="''${gappsWrapperArgs[@]}"
   '';
 
   meta = with lib; {
```
