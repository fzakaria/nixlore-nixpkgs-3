From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: Add wrapQtAppsHook.
Date: Thu, 16 Jan 2020 15:57:35 +0000
Message-ID: <77356.rc367500765@nixpkgs.nixlore.dev>
In-Reply-To: <77356.rc367489618@nixpkgs.nixlore.dev>
References: <77356@nixpkgs.nixlore.dev> <77356.rc367489618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77356#discussion_r367500765
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krop/default.nix b/pkgs/applications/graphics/krop/default.nix
> @@ -19,6 +19,11 @@ python3Packages.buildPythonApplication rec {
>      ghostscript
>    ];
>  
> +  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
> +  makeWrapperArgs = [

Hm, could it be that the `buildPythonApplication` interferes?

```
# When I remove the makeWrapperArgs
$ git diff
diff --git a/pkgs/applications/graphics/krop/default.nix b/pkgs/applications/graphics/krop/default.nix
index 401e5f6fc57..1455323b45e 100644
--- a/pkgs/applications/graphics/krop/default.nix
+++ b/pkgs/applications/graphics/krop/default.nix
@@ -20,9 +20,6 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-  makeWrapperArgs = [
-   "\${qtWrapperArgs[@]}"
-  ];
 
   # Disable checks because of interference with older Qt versions // xcb
   doCheck = false;

# And try to run the newly build krops, it fails with the same error as the linked issue.

[maarten@maarten-yoga:~/code/nix/nixpkgs/krop]$ $(nix-build  -A krop)/bin/krop
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)

# Reverting this state

[maarten@maarten-yoga:~/code/nix/nixpkgs/krop]$ git stash -- pkgs/applications/graphics/krop/default.nix
Saved working directory and index state WIP on krop-wrapQtAppsHook: 7d14a45b515 krop: Add wrapQtAppsHook. Closes #77339

[maarten@maarten-yoga:~/code/nix/nixpkgs/krop]$ $(nix-build  -A krop)/bin/krop
^C

# makes the program run properly 

[maarten@maarten-yoga:~/code/nix/nixpkgs/krop]$ 
```
