From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Sat, 05 Dec 2020 21:16:10 +0000
Message-ID: <75079.c739417140@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-739417140
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk 

> What problem ... it would solve

The problem I currently see is that there's no way for `pytorch-bin` to declare (in a manner visible to the user) that during runtime it actually depends on some more system libraries, on existence of `/run/opengl-driver/lib`, and on certain kernel modules being loaded. So that when one first tries to use nix with pytorch, they might be experiencing [certain frustration](https://logs.nix.samueldr.com/nixos/2020-11-26#4289101). And it's [not specific to pytorch](https://logs.nix.samueldr.com/nixos/2020-11-26#4289160).

I'll note though, that I was confused and I'm not suggesting to modify `LD_LIBRARY_PATH` anymore. I've, since previous discussion, already realized that adding `${nvidia_x11}/lib` to `LD_LIBRARY_PATH` in a derivation's hook wouldn't make sense, because at build time we wouldn't know which `nvidia_x11` version we need. In particular, running `5.3` kernel and trying `linuxPackages_5_4.nvidia_x11`, pytorch complains about "Error 804: forward compatibility was attempted on non supported HW".

`simpson` in IRC mentions kernel capabilities: https://logs.nix.samueldr.com/nixos/2020-11-26#4289162

The way I currently see it, there's a more general use case of "declaring runtime prerequisites". A prerequisite could be a kernel module loaded or a systemd socket present.
