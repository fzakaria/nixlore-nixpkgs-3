From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices.*.encrypted doesn't work
Date: Sun, 25 Oct 2020 10:12:16 +0000
Message-ID: <66406.c716122773@nixpkgs.nixlore.dev>
In-Reply-To: <66406@nixpkgs.nixlore.dev>
References: <66406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66406#issuecomment-716122773
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this closed? Has anyone confirmed that `swapDevices.*.encrypted` works as expected? Maybe I did something wrong but I am not able to make it work with a keyFile.

```nix
{
  swapDevices = [ {
        device = "/dev/disk/by-uuid/...ad"; # unlocked device
        encrypted = {
          enable = true;
          blkDev = "/dev/disk/by-uuid/...a2"; # encrypted partition
          keyFile = "/keyfile-swap.bin";
          label = "swap";
        };
  } ];
}
```
