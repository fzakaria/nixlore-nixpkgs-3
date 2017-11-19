From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: start gdm on tty7 rather than default tty1
Date: Sun, 19 Nov 2017 12:42:47 +0000
Message-ID: <31820.c345513669@nixpkgs.nixlore.dev>
In-Reply-To: <31820@nixpkgs.nixlore.dev>
References: <31820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31820#issuecomment-345513669
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix-build nixos/tests/gnome3-gdm.nix``` fails on my system. But it _also_ fails on master. Looking at hydra.nixos.org I see nixos.tests.gnome3-gdm failed, but due to "Cancelled by user". Hm...

On my system the test times out after printing this block of test repeatedly for a long time:

```
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
machine# No protocol specified
machine# xwininfo: error: unable to open display ":0.0"
machine: exit status 0
```

Anyway, I think we can revert 440178d729efbc279a70c93495b6212db029f180 ("gdm: don't start getty@tty1 if enabled"), and remove the other lines regarding "getty@tty1" in nixos/modules/services/x11/display-managers/gdm.nix.
