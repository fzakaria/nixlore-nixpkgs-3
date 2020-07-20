From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hal-hardware-analyzer: init at 2.0.0
Date: Mon, 20 Jul 2020 05:33:24 +0000
Message-ID: <76960.r451306215@nixpkgs.nixlore.dev>
In-Reply-To: <76960@nixpkgs.nixlore.dev>
References: <76960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76960#pullrequestreview-451306215
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on linux x86_64
- [x] executables tested on linux x86_64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected

##### Possible improvements

`hal -g` aborted in my system with
```
[20.07.2020 07:31:47] [core] [info] loading plugin '/nix/store/binw7skvbfw8qa8spyv0dlyvff3rbgjw-hal-hardware-analyzer-2.0.0/lib//libhal_gui.so'...
QSocketNotifier: Can only be used with threads started with QThread
[20.07.2020 07:31:47] [core] [info] Starting hal_gui.
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
Somebody running master should probably test this.

##### Comments
