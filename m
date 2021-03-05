From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Fri, 05 Mar 2021 01:28:06 +0000
Message-ID: <53901.c791075285@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-791075285
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WOW! I kinda wanted to have this and now it exists.

I don't think the security would suffer too much from the fact that files are re-signed on every `nixos-rebuild boot`, if the files are re-installed from the /nix/store every time. Then, if the system booted successfully with Secure Boot from the beginning, and the /nix/store wasn't tampered with, I don't think there's a chance someone untrusted could swap the bootloader. Quite the contrary, every rebuild will ensure the system is in bootable state and all the files are trusted.
