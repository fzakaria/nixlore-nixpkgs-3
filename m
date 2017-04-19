From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Wed, 19 Apr 2017 17:17:14 +0000
Message-ID: <24556.c295351877@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-295351877
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden: The code to write `/etc/hostid` during boot (before the SPL/ZFS modules are loaded) is here: https://github.com/NixOS/nixpkgs/blob/149656581df421eb4773bb5719652cd19cdabb00/nixos/modules/system/boot/stage-1.nix#L219-L227

That code gets called from here: https://github.com/NixOS/nixpkgs/blob/149656581df421eb4773bb5719652cd19cdabb00/nixos/modules/system/boot/stage-1-init.sh#L160-L162

That said, I'm pretty sure that Arch does things quite differently, so I think you would have more luck getting help for that issue in the Arch community...
