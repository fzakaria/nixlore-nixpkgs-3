From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 09 Jan 2020 21:37:44 +0000
Message-ID: <63720.c572768012@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-572768012
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I think it's because I was being silly and using `  boot.loader.generic-extlinux-compatible.enable = true;`. Without that, stuff works! Thanks for the example configs.

Now, onto another issue I've run into: we're all mounting the `FIRMWARE` partition as `/boot`... turns out this quickly fills up when trying to do NixOps deployments of any significance to the Pi.  
So, I was just going to hack around it by setting `  sdImage.bootSize = 2048;` in my image builder expression. However, I get the following assertion:
```
Failed assertions:
- The option definition `sdImage.bootSize' in `path/to/my/sdImage.nix' no longer has any effect; please remove it.
The boot files for SD image have been moved to the main ext4 partition. The FAT partition now only holds the Raspberry Pi firmware files. Changing its size may not be required.
```

As per the message, I don't think we should be mounting the `FIRMWARE` partition as `/boot` 🤔
