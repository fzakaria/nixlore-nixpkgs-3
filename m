From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Thu, 19 May 2016 17:05:54 +0000
Message-ID: <15498.c220389179@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-220389179
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is not actually the Qt libraries themselves because Nix's `RPATH` magic means each Qt program will always load the correct version, i.e. the libraries in the system path do not affect dynamic loading. The actual problem is with Qt's numerous plugins: these are (or can be) loaded from the system path. This would not be a problem if Qt had any notion of plugin versions, but it does not: Qt just loads whatever plugins it thinks it needs and segfaults be damned.

I originally approached this by making a limited emulation of `buildEnv` for Qt and KDE programs. Now I realize that is not the right way to go. For one thing, `buildEnv` already exists. For another, it's not good enough to _extend_ the plugin path every time an environment gets loaded. Every program must run in its _specific_, _pure_ environment.

So, this is what will happen: Qt 5 programs will stop propagating plugins into the user environment, but they will also absolutely, unconditionally stop working unless the package is made to use `makeQtWrapper` (as a consequence of being run in a more restricted environment). KDE 5 still needs all of its packages to live in a single environment (for other reasons). We will have something like `kde5Env` (based on `buildEnv`) and all your KDE 5 packages will have to go in there, or again, they will not work _at all_.

It will take more time for me to patch and document this. This is a very significant change, so I want the documentation especially to be very robust.
