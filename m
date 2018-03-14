From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5.systemsettings can't load: kcm_splashscreen, kcm_desktoptheme, kcm_lookandfeel
Date: Wed, 14 Mar 2018 20:53:43 +0000
Message-ID: <27050.c373171024@nixpkgs.nixlore.dev>
In-Reply-To: <27050@nixpkgs.nixlore.dev>
References: <27050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-373171024
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the user **ottidmes**  from #nixos IRC has recommended to add this inside systemPackages:

environment.systemPackages = with pkgs; [  
...  
(pkgs.runCommand "ln-phonon4qt5_backend" { } ''  
mkdir -p $out/lib/qt-5.9/plugins  
ln -s {/run/current-system/sw/lib/qt5,$out/lib/qt-5.9}/plugins/phonon4qt5_backend
'')  
...  
];

this has actually worked. Now I see two backends in settings and can also assign devices.
so the paths to backends are actually hardcoded.


I am really not in position to ask, but it would be so nice if there is a chance that you could push "proper" fix to this bug, @ttuegel . At least, newbies like me would seriously appreciate it!
