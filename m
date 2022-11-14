From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get in contact with Valve (Steam developers)
Date: Mon, 14 Nov 2022 15:34:20 +0000
Message-ID: <63837.c1313943582@nixpkgs.nixlore.dev>
In-Reply-To: <63837@nixpkgs.nixlore.dev>
References: <63837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63837#issuecomment-1313943582
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will probably find https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md useful. A lot of what's in that document was prompted by my discussions with NixOS developers.

> We also build our own Steam Runtime with some packages replaced by our versions for better experience - for example libpulseaudio, vulkan-loader and several others.

Sorry, this is something that is specifically not supported. The only supported way to run Steam itself is currently to use the `LD_LIBRARY_PATH` Steam Runtime, and the only supported way to use the `LD_LIBRARY_PATH` runtime is to use the specific build of it that is bundled with Steam.

Normally, packages in Valve's Steam Runtime are transparently ignored in favour of newer or equal versions from "the OS", so if you install both 32- and 64-bit versions of Vulkan-Loader, they will be used in preference to Valve's versions, as long as they are an equal or newer version. If Valve's version is strictly newer, it is a functional requirement that we must use it, because if your older version has strictly fewer symbols than Valve's, then games that have already started to refer to those newer symbols will not start. I say "the OS" but on NixOS, what I really mean is the FHS-style bubblewrap container that you run Steam inside, which is effectively behaving like a FHS-style OS from Steam's point of view. The logic for this is in `steam-runtime/setup.sh`.

It's not clear to me whether this mechanism is fully working on NixOS, because the way we find the newer versions relies on `ld.so.cache` and `ldconfig`, which are used in typical distributions like Ubuntu or Fedora, but generally not used in NixOS. I gave some advice on this when we were getting the newer container runtime working: basically, if you generate a `ld.so.cache` in your FHS-style container, so that running `/sbin/ldconfig -XNv` inside the container will list all of the FHS-style container's libraries (the same way it would on Ubuntu or Fedora), then the `LD_LIBRARY_PATH` Steam Runtime should work as intended, and prefer your FHS-style container's libraries over its own.

Similarly, if you install both 32- and 64-bit versions of libpulse in the FHS-style container, then Valve's version of libpulse should be detected as older and ignored. The same applies to almost every library: there are only a few exceptions for which we have to "pin" Valve's version because of historical ABI issues.

> We have a script which generates a package using metadata from steamrt deb repository

The apt repository intentionally only carries the packages that are in the current general-availability version and the current beta. This is how apt repositories normally work: continuing to carry old packages in an apt repository after they have been obsoleted is very unusual.

If what you want is a stable location to download old Steam Runtime binaries with fixed hash/contents, use https://repo.steampowered.com/steamrt-images-scout/snapshots/ which has a numbered subdirectory for every version we have released to the public since 2020 (we might start to clean up old versions one day, but I expect we'll probably always keep at least a year's worth of releases). The version-numbered directories correspond to `ubuntu12_32/steam-runtime/version.txt` in Steam, and each one contains a file named `steam-runtime.tar.xz` with the same content as Steam's `ubuntu12_32/steam-runtime/`.

`steamrt-images-heavy` has a similar structure, but corresponds to `ubuntu12_64/steam-runtime-heavy/version.txt` and ships as `steam-runtime-heavy.tar.xz` with the same content as Steam's `ubuntu12_64/steam-runtime-heavy/`.
