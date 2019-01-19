From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: bs=1000000 for dd args
Date: Sat, 19 Jan 2019 20:50:43 +0000
Message-ID: <54280.rc249257030@nixpkgs.nixlore.dev>
In-Reply-To: <54280.rc249121776@nixpkgs.nixlore.dev>
References: <54280@nixpkgs.nixlore.dev> <54280.rc249121776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54280#discussion_r249257030
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.xml b/nixos/doc/manual/installation/installing-usb.xml
> @@ -23,7 +23,7 @@ $ diskutil list
>  [..]
>  $ diskutil unmountDisk diskN
>  Unmount of all volumes on diskN was successful
> -$ sudo dd bs=1m if=nix.iso of=/dev/rdiskN
> +$ sudo dd bs=1000000 if=nix.iso of=/dev/rdiskN

Using cp seems to work but fails at the end, this can be avoided with `-X`  but that's a bsd/apple specific flag so it has the same problem as `dd bs=1m` vs `dd bs=1M`.

```
cp: could not copy extended attributes to /dev/rdisk3: Operation not permitted
```
