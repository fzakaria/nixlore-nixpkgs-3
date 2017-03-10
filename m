From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.35.0 -> 0.39.0
Date: Fri, 10 Mar 2017 21:48:32 +0000
Message-ID: <23725.c285793845@nixpkgs.nixlore.dev>
In-Reply-To: <23725@nixpkgs.nixlore.dev>
References: <23725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23725#issuecomment-285793845
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading meson worked without issue, but it broke the build script for libhttpseverywhere.

For some reason, I get this error when running

    nix-build -A meson -A libhttpseverywhere

> Meson encountered an error in file meson.build, line 56, column 0:
Tried to form an absolute path to a source dir. You should not do that but use
relative paths instead.

> To get include path to any directory relative to the current dir do

> incdir = include_directories(dirname)

> After this incdir will contain both the current source dir as well as the
corresponding build dir. It can then be used in any subdirectory and
Meson will take care of all the busywork to make paths work.

> Dirname can even be '.' to mark the current directory. Though you should
remember that the current source and build directories are always
put in the include directories by default so you only need to do
include_directories('.') if you intend to use the result in a
different subdirectory.

I'm not sure how to fix this without changing the downloaded meson.build explicitly.
