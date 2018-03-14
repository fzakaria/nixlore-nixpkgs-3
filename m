From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Wed, 14 Mar 2018 15:40:41 +0000
Message-ID: <31263.c373067361@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-373067361
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now convinced that Steam issue and #9415 (which is exactly my problem in #36881) are completely different problems.

For Steam games you want them to override their `LD_LIBRARY_PATH` with their stuff, but then you want to provide some libraries that are still missing after said overrides. `NIX_LD_LATE_RPATH` is a better solution for that compared to `NIX_LD_LIBRARY_PATH` because it honors `RPATH` of Steam libraries and doesn't allow overrides. It can also make FHS environments look more like a normal distro by setting `NIX_LD_LATE_RPATH=/usr/lib:/lib` or something.

However, both `NIX_LD_LATE_RPATH` and `NIX_LD_LIBRARY_PATH` are not a proper solution for #9415 (and non-NixOS #36881) because of https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-329966032 (I'm now convinced of the same). The absolutely proper solution there is `libcapsule` (https://git.collabora.com/cgit/user/vivek/libcapsule.git/, glvnd does similar things on per-screen basis), a work-around that works well with non-NixOS is https://github.com/guibou/nixGL/ (because using pure libraries from the same version as nixpkgs is simpler than patching the ones provided by user's distribution).

Any counterarguments?

I would like to start by porting nixGL directly to nixpkgs, patch it to override more stuff (e.g. `libpulseaudio`), and add an option to `buildEnv` (or something) to wrap all executables with that new nixGL. @guibou are you ok with me stealing your nixGL to nixpkgs?
