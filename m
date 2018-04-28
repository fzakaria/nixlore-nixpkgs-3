From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Sat, 28 Apr 2018 23:59:27 +0000
Message-ID: <39225.c385213494@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-385213494
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make a difference if you set something like the following in addition to `boot.kernelPackages = pkgs.linuxPackages_latest`?

```
  nixpkgs.config.packageOverrides = super: let self = super.pkgs; in {
    linuxPackages = pkgs.linuxPackages_latest;
};
```

I have had kernel modules not match up with the actual kernel in the past otherwise (#36318). I wonder if that makes a difference here.
