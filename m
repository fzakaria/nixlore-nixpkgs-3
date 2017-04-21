From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nvidia-firmware: init at 325.15 - calling all nvidia users
Date: Fri, 21 Apr 2017 14:08:51 +0000
Message-ID: <25075.c296200632@nixpkgs.nixlore.dev>
In-Reply-To: <25075@nixpkgs.nixlore.dev>
References: <25075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25075#issuecomment-296200632
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, I don't think so as the firmware is extracted from the binary driver, so I would imagine that it is loaded as part of the nvidia driver being loaded. But in any case, I'll test that out.

@dezgeg, is there some magic to loading the firmware files into the initrd? I've tried the following but it simply causes the kernel to panic during boot:

``` nix
{
  boot.initrd.prepend = [
    "${pkgs.firmwareLinuxNvidia}/lib/firmware/nouveau/*"
  ];
}
```

Do I need to make a cpio archive or something?

*edit*: The odd thing is, that if I do not add the package to ```hardware.firmware```, I get a different error message where nouveau complains it cannot load the firmware files although the file names are different - they are the actual names of the firmware files instead of the =.bin= files.
