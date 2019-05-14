From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Tue, 14 May 2019 14:44:19 +0000
Message-ID: <61366.rc283836829@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283494353@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283494353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283836829
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +      dde-desktop/data/applications/dde-computer.desktop
> +
> +    sed -i -e "s,/usr/lib/gvfs/gvfsd,${gvfs}/libexec/gvfsd," \
> +      dde-file-manager-lib/gvfs/networkmanager.cpp
> +
> +    # I do not know yet how to fix the ocurrence of QString("/etc/xdg/%1/%2") in 
> +    #   dde-file-manager-lib/interfaces/dfmsettings.cpp
> +    # Should it be fixed somehow, or can it stay as it is?

> Probably needs another patch to load things from `XDG_CONFIG_DIRS` I think.

Looking at the source code it can be seen that all the standard locations are tried before faling back to `/etc/xdg`: https://github.com/linuxdeepin/dde-file-manager/blob/master/dde-file-manager-lib/interfaces/dfmsettings.cpp#L298

``` c++
    const QStringList &list = QStandardPaths::standardLocations(type);

    QString path =
       list.isEmpty()
          ? QString("/etc/xdg/%1 %2").arg(qApp->organizationName()).arg(qApp->applicationName())
          : list.last();
```

Therefore this does not need a fix.
