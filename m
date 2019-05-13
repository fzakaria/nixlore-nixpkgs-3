From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Mon, 13 May 2019 23:29:17 +0000
Message-ID: <61366.rc283575612@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283490076@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283490076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283575612
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-mime-cache-paths.patch b/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-mime-cache-paths.patch
> @@ -0,0 +1,323 @@
> [...]
> +
> +-QString MimesAppsManager::getDDEMimeTypeFile()
> ++QStringList MimesAppsManager::getDDEMimeTypeFile()
> + {
> +-    return QString("%1/%2/%3").arg(getMimeInfoCacheFileRootPath(), "deepin", "dde-mimetype.list");
> ++    QStringList paths;
> ++    for (const QString path : getMimeInfoCacheFileRootPath())
> ++       paths.append(QString("%1/%2/%3").arg(path, "deepin", "dde-mimetype.list"));

[deepin-default-settings](https://github.com/linuxdeepin/default-settings) installs [`/usr/share/applications/deepin/dde-mimetype.list`](https://github.com/linuxdeepin/default-settings/blob/master/usr.share.d/applications/deepin/dde-mimetype.list) in Deepin Linux..

> Default settings for deepin destkop environment. This package does tweaking and to provide better experience of deepin desktop environment.

According to [repology](https://repology.org/project/deepin-default-settings/packages)  it is available only in Deepin linux and Arch AUR.
