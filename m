From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pycharm won't start due to JVM x11 error (non-NixOS Linux)
Date: Thu, 30 Jan 2020 20:52:11 +0000
Message-ID: <78728.c580454479@nixpkgs.nixlore.dev>
In-Reply-To: <78728@nixpkgs.nixlore.dev>
References: <78728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78728#issuecomment-580454479
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does work on my Ubuntu Mint Machine

`` nix-shell -p "jetbrains.pycharm-community" --run "pycharm-community`` starts Pycharm as expected. I tested with an older an a recent nixpkgs version.


```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/vbl3vri2fip4r90bmlaiijgbbvi6c482-nix-info
copying path '/nix/store/vbl3vri2fip4r90bmlaiijgbbvi6c482-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-26-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(rolf): `"nixpkgs-19.09pre173147.03050e9749e"`
 - nixpkgs: `/home/rolf/.nix-defexpr/channels/nixpkgs`


 $ nix-shell -p nix-info --run "nix-info -m"                           
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-29-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(rolf): `"nixpkgs-20.03pre211021.690dd986b23"`
 - nixpkgs: `/home/rolf/.nix-defexpr/channels/nixpkgs`

```
