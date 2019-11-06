From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 17:33:09 +0000
Message-ID: <72860.rc343230395@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.ceec19f682c6@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.ceec19f682c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343230395
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/udisks2.nix b/nixos/tests/udisks2.nix
> @@ -30,32 +30,41 @@ in
> [...]
> 
> -      $machine->succeed("udisksctl info -b /dev/vda >&2");
> -      $machine->fail("udisksctl info -b /dev/sda1");
> +      with lzma.open(
> +          "${stick}"
> +      ) as data, open(machine.state_dir + "/usbstick.img", "wb") as stick:
> +          stick.write(data.read())
> +          stick.close()

This should not be closed. The context manager will do it automatically.
