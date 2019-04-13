From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.deepin-anything: init at 0.0.7
Date: Sat, 13 Apr 2019 01:36:35 +0000
Message-ID: <59378.c482765464@nixpkgs.nixlore.dev>
In-Reply-To: <59378@nixpkgs.nixlore.dev>
References: <59378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59378#issuecomment-482765464
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TODO:**

- [x] It has a kernel module that has to be correctly installed.
- [x] It has a group/user that has to be setup.
- [x] It installs a dbus service and a systemd unit. A NixOS module may be a good idea.
- [x] It seems to have a plugin system that may need further investigation.
  The Deepin Anything Server seems to use an environment variable ([`DAS_PLUGIN_PATH`](https://github.com/linuxdeepin/deepin-anything/blob/master/server/lib/daspluginloader.cpp)) to determine where to look for plugins. Therefore nothing has to be fixed here. On the deepin and arch linux distributions it seems that only two files are installed there:
  - `/usr/lib/deepin-anything-server-lib/plugins/handlers/libdde-anythingmonitor.so` (from the `dde-file-manager` package)
  - `/usr/lib/deepin-anything-server-lib/plugins/handlers/libupdate-lft.so` (from the `deepin-anything package`)
- [ ] Because of that:
  - a wrapper with plugins for `deepin-anything` will be needed. Would it give cyclic dependencies, considering that `dde-file-manager` depends on `deepin-anything`, but also installs a plugin for `deepin-anything`?
  - or `DAS_PLUGIN_PATH` will have to be set to `/run/current-system/sw/lib/deepin-anything-server-lib/plugins` in a module, and `/lib/deepin-anything-server-lib/plugins` will have to be added to `pathsToLink`.

@worldofpeace, what do you think?
