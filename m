From: "Waelwindows" <Waelwindows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Sun, 06 Mar 2022 19:08:25 +0000
Message-ID: <66406.c1060020976@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-1060020976
X-GitHub-Login: Waelwindows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this closed? Has anyone confirmed that `swapDevices.*.encrypted` works as expected? Maybe I did something wrong but I am not able to make it work with a keyFile.

Can confirm it still doesn't work. My setup's essentially the same. 
```nix
{
  swapDevices = lib.mkForce [
    {
      device = "/dev/disk/by-uuid/31183799-..."; # my decrypted partition in /dev/mapper
      encrypted = {
        enable = true;
        keyFile = "/mnt-root/persist/swap.key";
        label = "swap";
        blkDev = "/dev/disk/by-uuid/b63bf5df-..."; # my encrypted LUKS partition
      };
    }
  ];
}
```
However, mine fails for another reason. It doesn't even seem to mount and open up the encrypted partition. Instead it waits for the `blkDev` to "come online" in Nix stage 1, and then fails. Then, it goes to Nix stage 2 where systemd waits for the `device` to come online and waits for a minute and a half.
