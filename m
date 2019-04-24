From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google Cloud image breaks sudo on upgrade to 19.03
Date: Wed, 24 Apr 2019 19:12:47 +0000
Message-ID: <60177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60177
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I booted the latest 18.09 image for Google, switched to my branch of nixpkgs (riding on top of `nixos-unstable`). Upon a `switch`, I became unable to elevate to root and was locked out of my instance.

Upon rebuilding, I paid closer attention, the Google Accounts service is not dropping the sudoers configuration bits into the right /run/ directory, and so my user being in the `google-sudoers` group is appearing to have no effect.

```
$ sudo ls /run/google-sudoers.d

```

cc: @adisbladis 
ref: https://github.com/NixOS/nixpkgs/pull/51566

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60177
