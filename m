From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get in contact with Valve (Steam developers)
Date: Tue, 15 Nov 2022 10:24:12 +0000
Message-ID: <63837.c1315102733@nixpkgs.nixlore.dev>
In-Reply-To: <63837@nixpkgs.nixlore.dev>
References: <63837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63837#issuecomment-1315102733
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, this is something that is specifically not supported. The only supported way to run Steam itself is currently to use the `LD_LIBRARY_PATH` Steam Runtime, and the only supported way to use the `LD_LIBRARY_PATH` runtime is to use the specific build of it that is bundled with Steam.

I just checked and we actually still do this. I thought we had removed the runtime from our FHSEnv but apparently we haven't. This is certainly something we want to move away from; especially now that Steam has pressure-vessel.

What about native games though? I've had at least one instance where the game crashed on NixOS but worked with the Steam runtime enabled (Talos principle VR).  
Is there a way to make Steam run everything via its runtime by default (without modifying user state)? It's a problem already and I'm not sure that'd get any better if we used our own libs rather than using our pinned steam-runtime's.

> the way we find the newer versions relies on `ld.so.cache` and `ldconfig`, which are used in typical distributions like Ubuntu or Fedora, but generally not used in NixOS. I gave some advice on this when we were getting the newer container runtime working: basically, if you generate a `ld.so.cache` in your FHS-style container, so that running `/sbin/ldconfig -XNv` inside the container will list all of the FHS-style container's libraries (the same way it would on Ubuntu or Fedora), then the `LD_LIBRARY_PATH` Steam Runtime should work as intended, and prefer your FHS-style container's libraries over its own.

This is great to know, thank you!

I've been seeing `ldconfig` errors in the Steam log and we've observed that bundled SDL2s' mechanism to switch themselves out with a newer version from the environment isn't working as expected, so I believe this is currently *not* working.

It's not clear to me however whether or not we *want* Steam to use our newer libraries over the runtime's in all cases. We move fast (a rolling channel similar to Fedora Rawhide and a stable one similar to regular Fedora releases) and wouldn't want to break peoples' gaming setups.

> If what you want is a stable location to download old Steam Runtime binaries with fixed hash/contents, use https://repo.steampowered.com/steamrt-images-scout/snapshots/

Note that the original issue is from 2019. We have been using the snapshots since 2020: https://github.com/NixOS/nixpkgs/commit/593c28b88617241a5ca69986a6aa5f57581e247a
