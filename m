From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA kernel/userspace interface issue due to cuda.so.1
Date: Tue, 02 May 2017 20:41:00 +0000
Message-ID: <11390.c298754574@nixpkgs.nixlore.dev>
In-Reply-To: <11390@nixpkgs.nixlore.dev>
References: <11390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11390#issuecomment-298754574
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that is becoming more clear to me is running Nix inside another distribution is that LD_PRELOAD/LD_LIBRARY_PATH were written under the implicit standard-distribution assumption that there is only one version of the core libraries.  They apply universally without mercy to everything creating conflicts as soon as you have multiple versions.  Even the wrappers that set LD_LIBRARY_PATH are problematic as any child process inherits the LD_PRELOAD/LD_LIBRARY_PATH settings.

For this reason I would almost suggest that maybe their support should be removed from the Nix dynamic linker/loader (`ld.so`) so resolution happens purely by RPATH.  Things like *run/opengl-driver/lib/* can be done instead by putting these impure paths into the libraries that require them as RPATHs in the *postFixup* phase.  For the few extreme cases where a static path can just not be made to work, the binary can be wrapped to load it directly via `ld.so` so the path specify via the `--library-path PATH` option (`ld.so --library-path $ldpath $prog`) .

A less drastic option might be to patch the Nix dynamic linker/loader so it uses NIX_LD_PRELOAD/NIX_LD_LIBRARY_PATH instead of LD_PRELOAD/LD_LIBRARY_PATH.  This is still broken though as you are effectively assuming that a particular Nix library is okay for all Nix binaries, which isn't technically true given Nix's support for multiple versions of libraries and binaries.
