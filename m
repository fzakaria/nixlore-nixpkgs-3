From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reproduce a Hydra build
Date: Mon, 25 Apr 2016 08:14:24 +0000
Message-ID: <14866.c214200116@nixpkgs.nixlore.dev>
In-Reply-To: <14866@nixpkgs.nixlore.dev>
References: <14866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14866#issuecomment-214200116
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered that nix-build wasn't using chroot all this time even though I thought I asked it to do so:

```
nix-build --option build-use-chroot true -A root
```

I was able to enable it only through system-wide configuration in /etc/nixos/configuration.nix
Why `--option build-use-chroot true` doesn't work?
