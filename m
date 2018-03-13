From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 15:44:01 +0000
Message-ID: <36881.c372711795@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372711795
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Hm, I see your point -- my understanding was only correct given that PulseAudio isn't started by apps when it's not available and this isn't the case as @oxij pointed out so it's a change of behavior. I don't have a strong opinion on whether we want this behavior (I'd probably not and this seems counter-intuitive to me but someone may rely on it).

@oxij 

> Do you mean I need to put `/lib32` in there somewhere?

No, rather you'll need to put `pkgsi686Linux.libpulseaudio` into `LD_LIBRARY_PATH` too if say `hardware.pulseaudio.support32Bit` is enabled.

> For them you can simply shove libs to where they belong in FHS environments.

The problem is that whether to enable PulseAudio is a system-wide decision and FHS environment is a package so we'd need new `config` flag "really enable PulseAudio" or something similar which NixOS module would then enable -- I don't like this personally but it can be done.

> Well, not exactly. It does need some env hackery, though. Correct.

Not only env hackery -- we don't have a good way to put libraries from Nixpkgs into users' `LD_LIBRARY_PATH` and we don't always want this too. Of course `LD_LIBRARY_PATH=/usr/lib` is also not an option. https://github.com/NixOS/nixpkgs/issues/9415 is the same issue about `libGL` which would probably only go away when we switch to `libglvnd`. The best solution we have until now is special runners like https://github.com/guibou/nixGL which would really worsen experience for PulseAudio+non-Nix users.
