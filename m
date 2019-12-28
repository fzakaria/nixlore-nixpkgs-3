From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5+xmonad no longer works after nixos/displayManager: introduce defaultSession #53843
Date: Sat, 28 Dec 2019 23:46:33 +0000
Message-ID: <76625.c569460060@nixpkgs.nixlore.dev>
In-Reply-To: <76625@nixpkgs.nixlore.dev>
References: <76625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76625#issuecomment-569460060
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix it (will make a PR):
```diff
modified   nixos/modules/services/x11/display-managers/default.nix
@@ -380,7 +380,7 @@ in
         wms = filter (s: s.manage == "window") cfg.displayManager.session;
 
         # Script responsible for starting the window manager and the desktop manager.
-        xsession = wm: dm: pkgs.writeScript "xsession" ''
+        xsession = dm: wm: pkgs.writeScript "xsession" ''
           #! ${pkgs.bash}/bin/bash
 
           # Legacy session script used to construct .desktop files from
```

Sorry for the breakage, should've caught that in the review, but didn't.
