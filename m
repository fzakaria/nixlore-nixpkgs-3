From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why testing kernel always get compiled??? I don't need it.
Date: Wed, 12 Sep 2018 23:52:52 +0000
Message-ID: <46466.c420836266@nixpkgs.nixlore.dev>
In-Reply-To: <46466@nixpkgs.nixlore.dev>
References: <46466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46466#issuecomment-420836266
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's what I did, please re -read the issue.
>
> as I stated clearly that every time I tried to update the system it pulls the testing kernel and build it and I am not able to figure out how. But the stable kernel version left in the EFI directory

I did Ctrl+F "linux_testing" and I do not see any build logs mentioning "linux_testing" on this issue page. I can see some of the commands you ran in the OP, but I don't see their outputs anywhere.

So, again, how did you come the conclusion that your system depends on "testing kernel"?

I expect to see the log that contains something matching "/nix/store/*linux_testing*.drv" to back up that claim then we could try to understand how that ends up in your system.

> I tried to to the point and I am not sure what did you mean.

Minimal configuration for your problem should look something like this

```
{pkgs, config, ...}:
{
  boot.kernelPackages = pkgs.linuxPackages_4_18;
  boot.loader.grub.device = "/dev/null";
  fileSystems = {
    "/" = { fsType = "tmpfs"; };
  };

  environment.systemPackages = [ pkgs.hello ];
}
```

Yours clearly has a lot of inconsequential stuff. It's only polite to show that you did your research by at the very least eliminating stuff that doesn't matter from your config. You might just discover and fix the problem yourself by doing just that.

> doesn't make much of a sense ...because I didn't claim anything falsely.  

Which I did not claim. I claim that I don't see any build logs backing up your claims.

Please also show the result of running `nix-store -qR /run/current-system | grep -i linux` on your system, it should be short enough for pasting here.
