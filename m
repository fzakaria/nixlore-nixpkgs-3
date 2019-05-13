From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Mon, 13 May 2019 23:33:52 +0000
Message-ID: <61366.rc283576531@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283491066@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283491066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283576531
X-GitHub-Login: romildo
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

I think it is a good idea to submit it upstream. But I do not know yet how receptive they would be about it. Because of that I prefer to keep the new indentation in the patch.
