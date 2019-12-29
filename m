From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Sun, 29 Dec 2019 22:22:29 +0000
Message-ID: <14472.c569547177@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-569547177
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# nixos-version
19.09.1594.fbe321e6669 (Loris)

# su -l root -c mandb
Processing manual pages under /run/current-system/sw/share/man...
/run/current-system/sw/bin/mandb: warning: cannot create catdir /var/cache/man/nixos
/run/current-system/sw/bin/mandb: can't create index cache /var/cache/man/nixos/29002: No such file or directory
/run/current-system/sw/bin/mandb: can't update index cache /var/cache/man/nixos/29002: No such file or directory
done.
```
Manually creating `/var/man/cache/nixos` fixes this.
From the [analogous issue for `locate`](https://github.com/NixOS/nixpkgs/issues/17397), it seems a systemd service is used to setup the locatedb. Should this be done for mandb as well?
