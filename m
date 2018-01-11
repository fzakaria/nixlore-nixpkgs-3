From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub on nix-17.09 and nix-unstable doesn't respect efiSupport
Date: Thu, 11 Jan 2018 16:50:01 +0000
Message-ID: <33593.c356989055@nixpkgs.nixlore.dev>
In-Reply-To: <33593@nixpkgs.nixlore.dev>
References: <33593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33593#issuecomment-356989055
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `boot.loader.grub.device = "nodev";` and check the relevant option at https://nixos.org/nixos/options.html#boot.loader.grub.device

`/dev/sdc` implies a BIOS installation, not an EFI one.
