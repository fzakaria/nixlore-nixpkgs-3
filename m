From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix directory creation
Date: Sun, 01 Mar 2020 15:58:50 +0000
Message-ID: <81104.c593112875@nixpkgs.nixlore.dev>
In-Reply-To: <81104@nixpkgs.nixlore.dev>
References: <81104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81104#issuecomment-593112875
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on my computer. I have to admit I'm not sure if it's good enough for multi-user setup or not, but it at least solves *my* problem!

```
:/var/lib/transmission]$ ls -al
total 24
drwxrwx---  6 transmission transmission 4096 Mar  1 17:55 .
drwxr-xr-x 29 root         root         4096 Feb 23 14:25 ..
drwxrwxr-x  3 transmission transmission 4096 Feb 23 14:25 .config
drwx------  5 transmission transmission 4096 Mar  1 17:55 config
drwxrwx---  4 transmission transmission 4096 Mar  1 12:50 Downloads
drwxrwx---  2 transmission transmission 4096 Mar  1 12:50 .incomplete
```

I can get to my downloads now. :)

Run on the following system:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.21, NixOS, 20.03beta358.4f8bc8e10bf (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta358.4f8bc8e10bf"`
 - channels(b): `"unstable-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
