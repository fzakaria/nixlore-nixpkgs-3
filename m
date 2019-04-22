From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-dock: init at 4.9.8
Date: Mon, 22 Apr 2019 09:29:20 +0000
Message-ID: <59244.c485375376@nixpkgs.nixlore.dev>
In-Reply-To: <59244@nixpkgs.nixlore.dev>
References: <59244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59244#issuecomment-485375376
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Added a wrapper,

I was originally thinking in defining the following in the deepin desktop manager module:
```
  environment.variables.DDE_DOCK_PLUGINS_DIR = [ "${config.system.path}/lib/dde-dock/plugins" ];
  environment.pathsToLink = [ "/lib/dde-dock/plugins" ];
```
instead of wrapping. It is a simpler technique already in use in nixos.

> we probably should package a plugin to test it.

`dde-file-manager` includes `lib/dde-dock/plugins/system-trays/libdde-disk-mount-plugin.so`

> There's a hardcoded path at `share/polkit-1/actions/com.deepin.dde.dock.overlay.policy`
>
> ```
> <annotate key="org.freedesktop.policykit.exec.path">/usr/sbin/[overlayroot-disable](url)</annotate>
> <annotate key="org.freedesktop.policykit.exec.path">/sbin/overlayroot-disable</annotate>
> ```
> Don't know what that's about.

[Protecting the Root Filesystem on Ubuntu with Overlayroot](https://spin.atomicobject.com/2015/03/10/protecting-ubuntu-root-filesystem/) is about overlayroot. I do not know details about it.
