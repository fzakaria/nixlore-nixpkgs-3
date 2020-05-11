From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt plugin paths handling in nixpkgs causes problems, software picking wrong plugins
Date: Mon, 11 May 2020 14:22:03 +0000
Message-ID: <86369.c626732191@nixpkgs.nixlore.dev>
In-Reply-To: <86369@nixpkgs.nixlore.dev>
References: <86369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86369#issuecomment-626732191
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why at all allow Qt apps to discover plugins which don't belong to its deps? If it's because of theme engines I think this should be handled separately.

Qt plugins are used for themes, input methods, image formats, integration between applications, and probably other things I'm forgetting at the moment. The reason that Qt applications are allowed to discover plugins that don't belong to their dependencies is: that is what plugins are used for in practice, and it's the behavior that Qt upstream and Qt application developers expect. The other options I am aware of are: 1. break all those things in subtle ways, or 2. require the user to rebuild all Qt packages on their system whenever they install a new Qt package. Both choices are unacceptable.

Note that item 2 above would also prevent using `nix-env`, but in any case I recommend that you do not use `nix-env`. Avoiding it will stop the "incompatible Qt library" error. If you choose to use `nix-env`, I recommend strongly that it is always kept up-to-date with the system, or at least consistent with itself. One way to do that is to write a Nix expression for the user environment and to always re-install the entire environment using `nix-env -ir`.

> My current idea is that for every Qt app we should collect all plugins of its dep closure in lib/ subdir of its nix store dir so that it can use it as QTDIR, as described in https://doc.qt.io/qt-5/deployment-plugins.html . Paths to global plugins like styles and input methods may be managed by wrappers which can both add and remove QT_PLUGIN_PATH components, but should print warnings about these changes.

There are two issues here that I want to discuss separately. First is managing the size of `QT_PLUGIN_PATH`. Second is having wrappers manage global plugins.

In the past, we have discussed controlling the size of `QT_PLUGIN_PATH` by building a symlink farm so that there is only one entry in `QT_PLUGIN_PATH`. Actually, we have discussed doing that in several ways, besides just a symlink farm. This is slightly different than what you proposed here:

> collect all plugins of its dep closure in lib/ subdir of its nix store dir so that it can use it as QTDIR

We cannot simply set the Nix store path as `QTDIR` because some (most?) applications have multiple output paths. We also want to avoid linking dependencies into the output path because it will cause huge conflicts when two applications with the same dependencies are installed into the user or system profile; the conflicts are resolvable, but it's not nice to create avoidable conflicts.

If you want to work on this, there is relevant prior art in #44047 and #85103.

The second issue is having the wrappers manage paths for global plugins. It seems to me that this will, in practice, amount to adding `/run/current-system/sw/lib/qt-x.y.z/plugins` to `QT_PLUGIN_PATH`.

Note that Qt plugins in Nixpkgs are slightly broken by `patchelf`. They should not have any Qt dependencies in `DT_RUNPATH`. Removing these entries would stop plugins from causing the "incompatible Qt library" error. Qt guarantees binary compatibility of plugins between library versions. The way dynamic linking works, each plugin would get the Qt library from the application that loads it. That's how the plugin loading works on other distributions. However, it requires all Qt libraries to be installed in the same prefix; in our case, that means we would need to abandon the multi-module build, and I think that would increase closure sizes significantly.
