From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: nixos-rebuild switch --upgrade fails with "This does not look like a tar archive"
Date: Sun, 31 May 2015 13:03:40 +0000
Message-ID: <8088.c107174172@nixpkgs.nixlore.dev>
In-Reply-To: <8088@nixpkgs.nixlore.dev>
References: <8088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8088#issuecomment-107174172
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Here are the commands I ran: 

``` bash
sudo rm -rf /nix/var/nix/channel-cache/
sudo nix-channel --update
sudo nixos-rebuild switch --upgrade
```

Now when I double checked, I ran these commands instead:

``` bash
sudo rm -rf /nix/var/nix/channel-cache/
sudo nixos-rebuild switch --upgrade
```

And now it works! Looking at [the manual](https://nixos.org/nixos/manual/sec-upgrading.html) I now see that you shouldn't run the update like I did the first time. 

Sorry for the noise and thanks for the feedback!
