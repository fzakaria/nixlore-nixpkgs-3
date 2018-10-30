From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxplugins-lv2: init at 0.5
Date: Tue, 30 Oct 2018 09:14:38 +0000
Message-ID: <48847.rc229225871@nixpkgs.nixlore.dev>
In-Reply-To: <48847.rc229139028@nixpkgs.nixlore.dev>
References: <48847@nixpkgs.nixlore.dev> <48847.rc229139028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48847#discussion_r229225871
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17103,6 +17103,8 @@ with pkgs;
>  
>    gxmessage = callPackage ../applications/misc/gxmessage { };
>  
> +  gxplugins.lv2 = callPackage ../applications/audio/gxplugins.lv2 { };

Having a top-level set `gxplugins` only makes sense if you want to group multiple derivations that logically belong together under a common name, like `gxplugins.lv2`, `gxplugins.foo`, `gxplugins.bar`, and you put them in a common `gxplugins` subdirectory below `pkgs`.  This doesn't seem to be the case here. Some examples in nixpkgs include `xorg`, `gnome3`, `vimPlugins`, `gitAndTools`, `xfce`. 

> Where does it say that?

Usually there's a "Details" link next to the ofborg eval check to a list of  all  (re)builds caused by the PR. This is missing here because ofborg didn't pick up the new package. But that's not an issue by itself, rather the reason why I noticed your're creating a top-level set. Nevermind.

> Should I also rename:   sisco.lv2 ...

If these are similar cases, yes. If you think they logically belong together because they're all lv2 plugins (your call), it might make sense to group all these in a top-level `lv2-plugins` set:  `lv2-plugins.sisco`, `lv2-plugins.eteroj`, `lv2-plugins.gxplugins` ...  If you want to do that, put them under an a common subdirectory `pkgs/applications/audio/lv2-plugins` and use `recurseIntoAttrs` in `top-level/all-packages.nix`, see the other examples mentioned.
