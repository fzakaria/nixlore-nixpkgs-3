From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.iso_minimal has a nondeterministic disk guid
Date: Sun, 24 Nov 2019 16:49:27 +0000
Message-ID: <74047.c557906424@nixpkgs.nixlore.dev>
In-Reply-To: <74047@nixpkgs.nixlore.dev>
References: <74047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74047#issuecomment-557906424
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof Thanks for taking a look at this!
I'd suggest to trace it down from `nixos/modules/installer/cd-dvd/iso-image.nix`, and how things are passed down to `make-iso9660-image.nix` - but I'm not exactly sure WHAT creates the GPT partition.
