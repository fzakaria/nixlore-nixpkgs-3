From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: thunderbird + enigmail not able to interact with gpg agent due to non-gui pinentry
Date: Mon, 04 Nov 2019 18:48:58 +0000
Message-ID: <72765.c549493853@nixpkgs.nixlore.dev>
In-Reply-To: <72765@nixpkgs.nixlore.dev>
References: <72765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72765#issuecomment-549493853
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To further clarify, I think this would fix it:

```
 defaultPinentryFlavor = 
   if xserverCfg.desktopManager.lxqt.enable 
   || xserverCfg.desktopManager.plasma5.enable then 
     "qt" 
   else if xserverCfg.desktopManager.xfce.enable
   || xserverCfg.desktopManager.xfce4-14.enable then 
     "gtk2" 
   else if xserverCfg.enable || config.programs.sway.enable then 
     "gnome3" 
   else 
     null; 
```
