From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Mon, 25 Oct 2021 20:53:48 +0000
Message-ID: <72354.c951321719@nixpkgs.nixlore.dev>
In-Reply-To: <72354@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#issuecomment-951321719
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since ec6c604b6ece1e43d98ae9df161980259f08acf1 from https://github.com/NixOS/nixpkgs/pull/127933 , this can be accomplished via configuration; it doesn't need to be explicitly supported in the qemu-vm module.  Thanks, @rnhmjoj!

The necessary configuration is now available at https://github.com/chkno/nixos-qemu-vm-isolation/blob/main/modules/qemu-vm-isolation.nix , which can be used as an example or directly as a library for folks that want this feature.
