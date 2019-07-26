From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Fri, 26 Jul 2019 18:57:47 +0000
Message-ID: <65069.c515563694@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-515563694
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To install the systemd service provided by a derivation:
```
systemd.packages = [ pkgs.the_derivation ];
```
To install the ppds:
```
services.printing.drivers = [ pkgs.the_derivation ];
```
About the `$out/var/captmon` directory: it should be created by the nixos module, not the derivation. For example, if it is possible to rename `/var/captmon` to `/var/lib/captmon`, then you can simply add this to the systemd unit:
```
StateDirectory=captmon
Group=lp
``` 
Otherwise you would have to use systemd-tmpfiles:
```
systemd.tmpfiles.rules = [  "d /var/captmon 0770 root lp -" ]
```
