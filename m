From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: libgcrypt11 url not working
Date: Wed, 24 Feb 2016 13:54:17 +0000
Message-ID: <13363.c188264497@nixpkgs.nixlore.dev>
In-Reply-To: <13363@nixpkgs.nixlore.dev>
References: <13363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13363#issuecomment-188264497
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I get an error:
```
root@subi:~# git clone git://github.com/NixOS/nixpkgs
Cloning into 'nixpkgs'...
remote: Counting objects: 664252, done.
remote: Compressing objects: 100% (87/87), done.
remote: Total 664252 (delta 47), reused 9 (delta 9), pack-reused 664153
Receiving objects: 100% (664252/664252), 310.49 MiB | 8.92 MiB/s, done.
Resolving deltas: 100% (441771/441771), done.
Checking connectivity... done.
root@subi:~# cd nixpkgs
root@subi:~/nixpkgs# git remote add channels git://github.com/NixOS/nixpkgs-channels
root@subi:~/nixpkgs# git fetch channels
From git://github.com/NixOS/nixpkgs-channels
 * [new branch]      nixos-13.10 -> channels/nixos-13.10
 * [new branch]      nixos-14.04 -> channels/nixos-14.04
 * [new branch]      nixos-14.04-small -> channels/nixos-14.04-small
 * [new branch]      nixos-14.12 -> channels/nixos-14.12
 * [new branch]      nixos-14.12-small -> channels/nixos-14.12-small
 * [new branch]      nixos-15.09 -> channels/nixos-15.09
 * [new branch]      nixos-15.09-small -> channels/nixos-15.09-small
 * [new branch]      nixos-unstable -> channels/nixos-unstable
 * [new branch]      nixos-unstable-small -> channels/nixos-unstable-small
 * [new branch]      nixpkgs-unstable -> channels/nixpkgs-unstable
root@subi:~/nixpkgs# git reset --hard channels/nixos-unstable
HEAD is now at 885acea Merge pull request #12891 from taku0/firefox-bin-44.0.1
root@subi:~/nixpkgs# git cherry-pick 9525abdeec4129de158369d323c673fa19c5fa64 b64192744a985a5214fb249565bef0841936d4ae
[master 0bfa0a5] steamPackages.runtime: use mirrors, add my mirror
 Author: Nikolay Amiantov <ab@fmap.me>
 Date: Fri Feb 19 14:07:09 2016 +0300
 2 files changed, 8 insertions(+), 2 deletions(-)
[master 5648245] steamPackages.runtime: 20151020 -> 2016-02-18
 Author: Nikolay Amiantov <ab@fmap.me>
 Date: Fri Feb 19 14:09:34 2016 +0300
 2 files changed, 837 insertions(+), 837 deletions(-)
root@subi:~/nixpkgs# nix-build -A steam
error: Package ‘steam-original-1.0.0.49’ in ‘/root/nixpkgs/pkgs/games/steam/steam.nix:31’ has an unfree license (‘unfreeRedistributable’), refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```
However I do have
```
    nixpkgs.config.allowUnfree = true;
```
in my configuration.nix
