From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: install desktop file
Date: Sun, 10 May 2020 20:38:28 +0000
Message-ID: <87282.rc422697217@nixpkgs.nixlore.dev>
In-Reply-To: <87282.patch.6bac73bc4aee@nixpkgs.nixlore.dev>
References: <87282@nixpkgs.nixlore.dev> <87282.patch.6bac73bc4aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87282#discussion_r422697217
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krop/default.nix b/pkgs/applications/graphics/krop/default.nix
> @@ -24,6 +24,10 @@ python3Packages.buildPythonApplication rec {
>     "\${qtWrapperArgs[@]}"
>    ];
>  
> +  postInstall = ''
> +    install -Dt $out/share/applications krop.desktop

The default behavior of `install` is to make the file executable. Hence:

```diff
diff --git i/pkgs/applications/graphics/krop/default.nix w/pkgs/applications/graphics/krop/default.nix
index 298ba1011e5..2337dfb370e 100644
--- i/pkgs/applications/graphics/krop/default.nix
+++ w/pkgs/applications/graphics/krop/default.nix
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   postInstall = ''
-    install -Dt $out/share/applications krop.desktop
+    install -m666 -Dt $out/share/applications krop.desktop
   '';
 
   # Disable checks because of interference with older Qt versions // xcb
```
