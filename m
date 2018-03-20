From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Tue, 20 Mar 2018 09:45:40 +0000
Message-ID: <37369.c374535236@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374535236
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij 

> Why? `nixGL`-style wrapper can wrap any version of the driver, including exactly the same version as used by the distro.

That's not always possible -- host distribution can run any given version of a driver, not just from our given set. Even if they use some "latest" driver "latest" is in desync with our "latest" so it would frequently break on updates of either nixpkgs or host OS.

> I agree, but making someone's machine to boot into tty instead of X would be unfortunate. I'll check all the drivers I can with this branch later this week.

Much appreciated! I only have Intel and modern Nvidia machines. You'd want to check `amdgpu-pro`, `ati_unfree` (not sure it works in NixOS) and a very old `legacy_173` nvidia driver -- the rest of NVIDIA should be covered by the generic builder (not immune of course).

> We can't. But we can make `nix-env` to print a warning when installing and updating packages and we can make a version of `buildEnv` that wraps all binaries. A simple idea how that can be done without patching `nix`: just `trace` warnings in stdenv's `mkDerivation` when evaluating without `config.binariesWillRunInNixOSLikeEnvironment` (or `config.IKnowIShouldUseTheWrapper`, or whatever) option (and set that option in NixOS by default). (And I wanted to implement such warnings for #36229 (comment) anyway).

That's painful for the vast majority of users who _don't_ use OpenGL, but the idea is good -- we can show warnings if something in `meta` exists, like `glUsed = true;` (and this `config` value is not set). I like this but not yet sure removing standard paths from our libraries is a good idea for reasons of proprietary drivers above.

> If things never work without you doing the proper thing (the wrapper) then (if you didn't already see the warning described above) you would simply look up the "no libGL" error message and find #9415/the documentation. Meanwhile, with the FHS hacks in place errors are going to be wildly different depending on the user's config/installed libraries.

Agreed but combined with warnings it could be better than just warnings -- people still know it can be problematic but sometimes it just works. Actually I won't expect much problems with proprietary drivers because they are usually minimal in their use of `libc` and don't use `libstdc++` at all. Most problems came from Radeon open-source drivers because they use `libstdc++` and LLVM extensively (not that it's a bad thing!). Also, as @dezgeg noticed, we already do this with Nix-on-NixOS too with OpenGL drivers and also with e.g. Qt modules.

> I would even go as far as to replace the `driverLink` thing with a env variable NixOS would set by default. This way NixOS would use the same code path as non-NixOS with `nixGL`-style wrapper and non-NixOS problems like #9415 would simply be impossible.

Good idea actually --right now it'd be much more difficult to set all necessary paths for `nixGL`. Maybe I'll look into this (not in the near future though).
