From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Sat, 09 Mar 2019 21:15:41 +0000
Message-ID: <57027.rc264014827@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc264013579@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc264013579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r264014827
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gedit/block-update-desktop.patch b/pkgs/desktops/gnome-3/apps/gedit/block-update-desktop.patch
> @@ -0,0 +1,15 @@
> [...]
> +     subprocess.call(['gtk-update-icon-cache', '-qtf',
> +                      os.path.join(datadir, 'icons', 'hicolor')])
> + 
> +-    print('Updating desktop database...')
> +-    subprocess.call(['update-desktop-database', '-q',
> +-                     os.path.join(datadir, 'applications')])
> ++    # print('Updating desktop database...')
> ++    # subprocess.call(['update-desktop-database', '-q',

Hmm, right the commit message is misleading, the problem was most likely not having access to `update-desktop-database`. Might be better to add `desktop-file-utils` to nativeBuildInputs I guess.
