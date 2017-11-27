From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-info one-liner from issue template don't work on darwin
Date: Mon, 27 Nov 2017 00:38:37 +0000
Message-ID: <32088.c347052299@nixpkgs.nixlore.dev>
In-Reply-To: <32088@nixpkgs.nixlore.dev>
References: <32088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32088#issuecomment-347052299
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the nix-info output, your root user has a very old channel, which is providing the path for `<nixpkgs>`. You'd probably be better off deleting the root channel:
```
$ sudo su -
# nix-channel --remove nixpkgs
```
Note the confusing behavior is because nix-env uses ~/.nix-defexpr and nix-shell uses NIX_PATH.
