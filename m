From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle dist - Failed to load native library 'libnative-platform.so' for Linux amd64
Date: Thu, 08 Feb 2018 12:06:31 +0000
Message-ID: <34707.c364092422@nixpkgs.nixlore.dev>
In-Reply-To: <34707@nixpkgs.nixlore.dev>
References: <34707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34707#issuecomment-364092422
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

madveru from #nixos IRC tried to build it from my git clone and got a different error:

> ~/github/nixos/nixpkgs(:10915ff1919|…) % g cd razvan-panda/freeplane 
> Previous HEAD position was 10915ff1919... Freetype GL: init at 2017-08-10
> HEAD is now at a8e528684b8... Freeplane
> ~/github/nixos/nixpkgs(:a8e528684b8|…) % nix-build -A freeplane
> these derivations will be built:
>   /nix/store/i3x16vnhf3q58qg5yqfigzxgi34050z0-freeplane-1.6.13.drv
> building '/nix/store/i3x16vnhf3q58qg5yqfigzxgi34050z0-freeplane-1.6.13.drv'...
> unpacking sources
> unpacking source archive /nix/store/c0j5hgpfs0agh3xdnpx4qjy82aqkiidv-freeplane_src-1.6.13.tar.gz
> source root is freeplane-1.6.13
> setting SOURCE_DATE_EPOCH to timestamp 1517769626 of file freeplane-1.6.13/gitinfo.txt
> patching sources
> configuring
> no configure script, doing nothing
> building
> Starting a Gradle Daemon (subsequent builds will be faster)
> 
> FAILURE: Build failed with an exception.
> 
> * Where:
> Build file '/build/freeplane-1.6.13/build.gradle' line: 2
> 
> * What went wrong:
> Plugin [id: 'nebula.ospackage', version: '4.4.0'] was not found in any of the following sources:
> 
> - Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
> - Plugin Repositories (could not resolve plugin artifact 'nebula.ospackage:nebula.ospackage.gradle.plugin:4.4.0')
>   Searched in the following repositories:
>     Gradle Central Plugin Repository
> 
> * Try:
> Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output. Run with --scan to get full insights.
> 
> * Get more help at https://help.gradle.org
> 
> BUILD FAILED in 2s

Possibly `libnative-platform.so` was loaded during his build and it continued with the gradle plugins.
