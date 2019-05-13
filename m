From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Mon, 13 May 2019 19:04:26 +0000
Message-ID: <61366.rc283491066@nixpkgs.nixlore.dev>
In-Reply-To: <61366.patch.e645c763b474@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.patch.e645c763b474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283491066
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-mime-cache-paths.patch b/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-mime-cache-paths.patch
> @@ -0,0 +1,323 @@
> [...]
> +-    foreach (QString desktop, audioDesktopList) {
> +-        const QString path = QString("%1/%2").arg(mimeInfoCacheRootPath,desktop);
> +-        if(!QFile::exists(path))
> +-            continue;
> +-        DesktopFile df(path);
> +-        AudioMimeApps.insert(path, df);
> +-    }
> ++    for (const QString mimeInfoCacheRootPath : getMimeInfoCacheFileRootPath()) {

lots of changes below here look like indentation, do we need that in the patch?

If you plan too submit it upstream it doesn't matter too much though.
