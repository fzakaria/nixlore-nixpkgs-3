From: "Yury-Zakharov" <Yury-Zakharov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Download_of_=E2=80=98https://nixos.org/channels/nixpkgs/nixexpr?= =?utf-8?q?s.tar.bz2=E2=80=99_failed?=
Date: Tue, 28 Feb 2017 23:32:59 +0000
Message-ID: <23307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23307
X-GitHub-Login: Yury-Zakharov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to upgrade from unstable to stable getting the following:
Executing **nix-channel --update** results in
> downloading Nix expressions from ‘https://nixos.org/channels/nixpkgs/nixexprs.tar.bz2’...
> curl: (22) The requested URL returned error: 404 Not Found
> /nix/store/iz89ciwqjfad7n8bddw4whwfq8h5rj4x-nix-1.10/bin/nix-prefetch-url: download of ‘https://nixos.org/channels/nixpkgs/nixexprs.tar.bz2’ failed
> cannot fetch ‘https://nixos.org/channels/nixpkgs/nixexprs.tar.bz2’
> 
Executing **nixos-rebuild switch --upgrade** results in system shutdown after random period of time.

### Steps to reproduce
Execute nix-channel --update
or
Execute 
nixos-rebuild switch --upgrade

## Technical details

* System: 16.03pre73106.b1dca6c (Emu)
* Nix version: nix-env (Nix) 1.10
* Nixpkgs version: 17.03pre102064.8fcd1a0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23307
