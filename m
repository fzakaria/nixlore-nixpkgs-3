From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: error when local url is a string
Date: Mon, 26 Mar 2018 12:14:52 +0000
Message-ID: <17747.c376145099@nixpkgs.nixlore.dev>
In-Reply-To: <17747@nixpkgs.nixlore.dev>
References: <17747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17747#issuecomment-376145099
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get same error but for remote URLs
This patch https://github.com/NixOS/nixpkgs/compare/master...danbst:nixos-shell.diff works only for non-sandbox environment, with sandbox I get:
```
building '/nix/store/yxljb0pa5mlsgbdpi3fw1lix9kwjf4v3-nixos-shell-1e89619.drv'...
builder for '/nix/store/yxljb0pa5mlsgbdpi3fw1lix9kwjf4v3-nixos-shell-1e89619.drv' failed with exit code 1; last 5 log lines:
  exporting https://github.com/wavewave/nixos-shell.git (rev 1e896190f7971e963efed6c3db45c6783dc9032b) into /nix/store/8l3gsnx768kbdp63gchnmr75ncaz9myk-nixos-shell-1e89619
  Initialized empty Git repository in /nix/store/8l3gsnx768kbdp63gchnmr75ncaz9myk-nixos-shell-1e89619/.git/
  fatal: unable to access 'https://github.com/wavewave/nixos-shell.git/': Could not resolve host: github.com
  fatal: unable to access 'https://github.com/wavewave/nixos-shell.git/': Could not resolve host: github.com
  Unable to checkout 1e896190f7971e963efed6c3db45c6783dc9032b from https://github.com/wavewave/nixos-shell.git.
```
