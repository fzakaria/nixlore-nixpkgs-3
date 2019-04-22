From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-polkit-agent: set plugins dir from environment variable
Date: Mon, 22 Apr 2019 09:35:02 +0000
Message-ID: <59941.rc277249436@nixpkgs.nixlore.dev>
In-Reply-To: <59941.rc277189700@nixpkgs.nixlore.dev>
References: <59941@nixpkgs.nixlore.dev> <59941.rc277189700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59941#discussion_r277249436
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-polkit-agent/dde-polkit-agent.plugins-dir.patch b/pkgs/desktops/deepin/dde-polkit-agent/dde-polkit-agent.plugins-dir.patch
> @@ -0,0 +1,27 @@
> [...]
> +--- a/pluginmanager.cpp
> ++++ b/pluginmanager.cpp
> +@@ -34,7 +34,8 @@ QList<QButtonGroup*> PluginManager::reduceGetOptions(const QString &actionID)
> + void PluginManager::load()
> + {
> +
> +-    QDir dir("/usr/lib/polkit-1-dde/plugins/");
> ++    QDir dir(QProcessEnvironment::systemEnvironment().value("DDE_POLKIT_PLUGINS_DIR", "/usr/lib/polkit-1-dde/plugins/"));

> Can you give me an example or a source where DDE ships a plugin like this for polkit?

`lib/polkit-1-dde/plugins/libdpa-ext-gnomekeyring.so` from [`dpa-ext-gnomekeyring`](https://github.com/linuxdeepin/dpa-ext-gnomekeyring)
