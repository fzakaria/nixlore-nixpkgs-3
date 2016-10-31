From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install NixOS on Thinkpad x1 carbon
Date: Mon, 31 Oct 2016 20:38:54 +0000
Message-ID: <19440.c257413742@nixpkgs.nixlore.dev>
In-Reply-To: <19440@nixpkgs.nixlore.dev>
References: <19440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19440#issuecomment-257413742
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pradeepcheers the nix file you linked does not mention grub anywhere, are you using grub or systemd-boot?

In any way, on my system I am using something like that:

```
  boot.loader.grub = {
   enable = true;
   version = 2;
   efiSupport = true;
   device = "nodev";
  };
  boot.loader.efi.canTouchEfiVariables = true;
```

and have the EFI partition mounted on `/boot`, as you seem to have.
