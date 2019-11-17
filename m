From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Sun, 17 Nov 2019 11:55:58 +0000
Message-ID: <24374.c554738298@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-554738298
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thanegill awesome, thank you!

Is it possible to list a bit more information like NixOS channel of the generation and Kernel version like it's shown in the bootloader?

Edit: Found a way.

`/nix/var/nix/profiles/system` contains links to all the generations, you can just `ls -l` it and the nix store paths they point to each contain channel and version.

These nix store paths then contain a `kernel` link which you can also `ls -l` or `readlink` to print that generation's kernel's nix store path which contains the kernel version of course.
