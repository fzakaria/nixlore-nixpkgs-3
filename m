From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Fri, 16 Nov 2018 20:59:28 +0000
Message-ID: <48116.c439525510@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-439525510
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icon caches are needed by GTK applications (which are graphical applications) and may run in one of the GDK backends. [Running GTK+ Applications](https://developer.gnome.org/gtk3/stable/gtk-running.html) mentions the following backends:

- **quartz** the native Quartz backend
- **win32** the native backend for Microsoft Windows
- **x11** the native backend for connecting to X11 servers.
- **broadway** the Broadway backend for display in web browsers
- **wayland** the Wayland backend for connecting to Wayland display servers
- **mir** the Mir backend for connecting to Mir display servers

Which of these backends are supported in NixOS? Is there a module for each supported backend?

>We could set it to true in xserver.nix. I did something similar for the XDG modules, but I wasn't brave enough to make the default be false, because no doubt some people are running with weird systems but still want GTK icons.

Is it plausible to disable it by default and enable it in module `xserver.nix`?

Those running *with weird systems* without xserver but still wanting GTK icons could enable it explicitly.
