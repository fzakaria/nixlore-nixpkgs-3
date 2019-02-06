From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Manual is wrong. How to install?
Date: Wed, 06 Feb 2019 19:16:19 +0000
Message-ID: <55332.c461150462@nixpkgs.nixlore.dev>
In-Reply-To: <55332@nixpkgs.nixlore.dev>
References: <55332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55332#issuecomment-461150462
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need:
```
boot.loader.grub.devices = [ "/dev/nvme0n1" ];
boot.loader.grub.efiSupport = true;
```

EDIT: this is not related to your issue, but with EFI it seems useful to set:
```
boot.loader.efi.canTouchEfiVariables = true;
```
