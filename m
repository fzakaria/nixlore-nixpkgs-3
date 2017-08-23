From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Wed, 23 Aug 2017 00:11:47 +0000
Message-ID: <24386.c324185301@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-324185301
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'm trying to find a workaround  by prefixing the key name with "aa" but it do not work. Even if the keyfile device is loaded first I have the same error as you: waiting 10 second...

I used the gist you provide (https://gist.github.com/CMCDragonkai/6456d974982e09d4fe71f339f9029bd3)  , but I think I am missing the extra steps describe at the end of it:
```
 # prepend the CPIO archive to the initial ramdisk
 # it will be available at stage-1 boot as /luks-key.img
```

How do you prepend the CPIO archive to the initial ramdisk?

Here is my config just in case:
``` nix
  boot.initrd.luks.devices =
  let
    luks_key_name = "aa-luks-key-encrypted";
    luks_key = "/dev/mapper/${luks_key_name}";
  in
  [
    {
      name = luks_key_name;
      device = "/luks-key.img";
    }
    {
      name = "root";
      device = "/dev/disk/by-uuid/c3a6ae03-368b-4877-b8a3-9d02c0a64d47";
      keyFile = luks_key;
      preLVM = true;
      allowDiscards = true;
    }
    {
      name = "home";
      device = "/dev/disk/by-uuid/edea857a-8e93-4eaf-b7cd-e94b753cd573";
      keyFile = luks_key;
      preLVM = true;
      allowDiscards = true;
    }
  ];
```
