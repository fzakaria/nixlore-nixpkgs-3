From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake can't find gdkconfig.h and glibconfig.h
Date: Tue, 15 Oct 2019 21:42:27 +0000
Message-ID: <71091.c542417422@nixpkgs.nixlore.dev>
In-Reply-To: <71091@nixpkgs.nixlore.dev>
References: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091#issuecomment-542417422
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I understand the problem.

If you add `gtk2` to `buildInputs`, and also added `pkgconfig` to `nativeBuildInputs`, the tooling will add the directory of `.pc` files from the corresponding `dev` output to `PKG_CONFIG_PATH` - so pkgconfig will be able to provide these locations if the build system of the package you're building asks it.

This is also (somewhat) documented in the [nixpkgs manual](https://nixos.org/nixpkgs/manual/) and [NixOS wiki](https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F).

If the buildsystem doesn't use pkgconfig, but hardcodes this to some FHS paths, or requires you to set other variables, there's not much nix can do, how should it know how to configure the build system?
