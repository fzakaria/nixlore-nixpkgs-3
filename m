From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Tue, 05 Nov 2019 23:26:15 +0000
Message-ID: <72860.rc342849859@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.ceec19f682c6@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.ceec19f682c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r342849859
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/udisks2.nix b/nixos/tests/udisks2.nix
> @@ -30,32 +30,42 @@ in
> [...]
> -      $machine->succeed("udisksctl info -b /dev/vda >&2");
> -      $machine->fail("udisksctl info -b /dev/sda1");
> +      stick = open(machine.state_dir + "/usbstick.img", "wb")
> +      with lzma.open(
> +          "${stick}"
> +      ) as data:
> +          stick.write(data.read())
> +          stick.close()

```python
      with lzma.open("${stick}") as data, open(machine.state_dir + "/usbstick.img", "wb") as stick:
          stick.write(data.read())
```

Will need to check if there is not even nicer API.
