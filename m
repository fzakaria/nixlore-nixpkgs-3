From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Wed, 31 Mar 2021 02:00:33 +0000
Message-ID: <56040.c810699199@nixpkgs.nixlore.dev>
In-Reply-To: <56040@nixpkgs.nixlore.dev>
References: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040#issuecomment-810699199
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry, I think my explanation was a bit cumbersome (I imagine at that time I have spent all my mental power on figuring out the cause 😁).

So, this involves three steps:

1. Boot into a system that has no wireguard.
2. Enable wireguard in your config without upgrading NixOS (alternatively: upgrade to a newer version of NixOS but one that comes with the same kernel version).
    Now you have no module in `.../booted-system/.../$(uname -r)/` but the module gets loaded from `.../current-system/.../$(uname -r)/`.
3. Upgrade NixOS to a version that ships with a newer kernel.
    You still have no module in `.../booted-system/.../$(uname -r)/` (it was never there in the first place) _and_ now there is no module in `.../current-system/.../$(uname -r)/` (since `uname -r` is now different from the version of the kernel in `current-system`).

@asymmetric what you are saying is also true, in your case steps 2 and 3 just essentially get squashed into one. What makes this particular issue so subtle is that in the 3-step process between steps 2 and 3 you actually have working wireguard and the module is actually loaded, even though it no longer exists at the paths that `modeprobe` tries.
