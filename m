From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 18:33:42 +0000
Message-ID: <22284.c276148918@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276148918
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`EXTRASYSCONFDIR` isn't meant to be used in this manner; by placing it in `NIX_CFLAGS_COMPILE` we'd be circumventing the value provided to it by the build system, which is a little bit ugly.

Using `XDG_DATA_DIRS` confers a variety of benefits. For one, it should Just Work in *any* chroot, FHS or something more exotic, that sets that variable correctly, which is a prerequisite for many other applications to be well-behaved. Supporting the user's profile would also otherwise require nontrivial patching. Finally, I believe adding `/run/opengl-driver{,32}` to `XDG_DATA_DIRS` as we already have done is perfectly legitimate and consistent with the intended semantics of the variable: packages are installed there and their data should show up in searches in general. Vulkan is the first case where we need this (afaik) but it may not be the last. As discussed in the previous issue, having such a location (vs. using the system profile) is justified because hardware drivers often cannot be updated independently of the kernel, and `nixos-rebuild switch` shouldn't break your system.

I agree that the size and scope of this patch is a maintenance problem, which is why I'm working to upstream it, at which point NixOS (and other non-FHS distros too) will need neither a patch nor any sketchy compile flags. I believe there's a clear case to be made that the new behavior is strictly more portable and correct than the old, so I think it has good odds of being merged before the next time we need to update this package.

As far as hardcoded values vs. environment variables agree, that's a bit of a philosophical question which departs from the immediate practical benefits this patch confers. The XDG basedir spec exists and is widely used, and programs are simpler and more portable in both source and binary form than they once were as a result. Without it, we wouldn't be able to install nontrivial programs in user profiles without immense amounts of patching.
