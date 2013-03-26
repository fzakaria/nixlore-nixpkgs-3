From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] Unify kernel builds
Date: Tue, 26 Mar 2013 15:43:52 +0000
Message-ID: <412.c15466191@nixpkgs.nixlore.dev>
In-Reply-To: <412@nixpkgs.nixlore.dev>
References: <412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412#issuecomment-15466191
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra:
- nvidia-x11 build is now fixed on newer kernels, thanks!
- The original reason I added linux-sources was because the tarball unpacking was taking so damn long when I was first getting manual-config to work. I've since found a few reasons for keeping it around:
  - Several different derivations (the kernel builder itself, the generic config file generator, klibc, kernel headers) use the unpacked tarball at different stages in the build process. Given its size, it seems unfortunate to unpack it every time.
  - `make modules_install` makes a symlink to the source tree in `lib/modules/${modDirVersion}/source` and `lib/modules/${modDirVersion}/build/source`, and the external module build process expects those symlinks. In the past we've fudged it by NIX_CFLAGS_COMPILE hackery and manually copying files (and which files we've copied has had to be changed several times), but now far more things Just Work.
- The `dev` output contains the full build tree, so all of the object files etc. Probably we can selectively remove significant portions of that without breaking external module builds. Originally I had only considered the case where either you built everything locally or hydra built everything, but for proprietary modules that's not really possible (and the `dev` output gets pulled in for every external module). Since maybe some tools will want the object files around for debugging or symbols or whatever, maybe I'll make it an option. What do you think?
