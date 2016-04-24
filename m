From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS installer tests: Add a test using Gummiboot
Date: Sun, 24 Apr 2016 22:40:42 +0000
Message-ID: <14957.c214055853@nixpkgs.nixlore.dev>
In-Reply-To: <14957@nixpkgs.nixlore.dev>
References: <14957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14957#issuecomment-214055853
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's booting correctly here too. It indeed seems the installer itself somehow isn't booting with UEFI. I added:

```
virtualisation.useEFIBoot = mkIf (bootLoader == "gummiboot") true;
```

to the machine configuration, but it still doesn't seem to boot using EFI.

I was thinking ideally you'd want to use the ISO for booting the installer. That is a more real-life scenario and I know that supports EFI. However, since we already have the boot tests for the ISO, that functionality is already covered by those tests. So, ideally, but not that important.

That said, it's about the second boot. That certainly boots with EFI with this PR (I see EFI related output from the kernel), so this is better than what we had before. This combined with the ISO boot tests should cover most of what is needed for EFI installations.

I guess it doesn't hit the #14902 issue because it doesn't change the gummiboot configuration when it executes `nixos-rebuild switch`. Not sure if it's worth doing something about that.

Other than that, :+1:
