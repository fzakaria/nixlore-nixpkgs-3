From: "mlen" <mlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.zfs.autoScrub.enable renders system unbootable
Date: Mon, 24 Jun 2019 17:31:24 +0000
Message-ID: <53583.c505105840@nixpkgs.nixlore.dev>
In-Reply-To: <53583@nixpkgs.nixlore.dev>
References: <53583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53583#issuecomment-505105840
X-GitHub-Login: mlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I reproduced this on 19.03 yesterday. The unit already contained `After=multi-user.target`, so it seems it is not sufficient to fix this. Some data about my system:
```
$ nixos-version 
19.03.172883.1601f559e89 (Koi)
$ uname -a
Linux crow 4.19.50 #1-NixOS SMP Tue Jun 11 10:20:57 UTC 2019 x86_64 GNU/Linux
$ readlink $(which zfs)
/nix/store/q4jv6p15j4mh2d9slahhak2b2znbfix4-zfs-user-0.7.13/bin/zfs
```
