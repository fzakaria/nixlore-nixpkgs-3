From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stack usage
Date: Fri, 09 Oct 2015 23:43:21 +0000
Message-ID: <10295.c147012099@nixpkgs.nixlore.dev>
In-Reply-To: <10295@nixpkgs.nixlore.dev>
References: <10295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10295#issuecomment-147012099
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `stack --extra-lib-dirs=/nix/store/2w6z5pijhqj6v40mwc31wqclji666n8g-gmp-5.1.3/lib build` all right. But cat I do it without this hardcode?
**UPD:** fixed by

``` shell
$ cd ; nix-channel --update ; ln -s /nix/var/nix/profiles/per-user/netsu .nix-profile
```

May I broke it by deleting .nix\* in `~`?
