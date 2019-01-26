From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OverlayFS broken on NixOS Kernel 4.19 and 4.20
Date: Sat, 26 Jan 2019 21:11:15 +0000
Message-ID: <54509.c457866341@nixpkgs.nixlore.dev>
In-Reply-To: <54509@nixpkgs.nixlore.dev>
References: <54509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54509#issuecomment-457866341
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to debug the issue but I'm confused right now.

I tried to run the tests without the patches in https://github.com/NixOS/nixpkgs/pull/52942 but I then get the error:

```
switch_root: can't execute '/nix/store/i9rxcghqk9glylabsdl5wmnwv7w853wj-nixos-system-machine-19.03.git.4fb8bc8/init': Operation not permitted
```
I'm not sure this is actually the issue https://github.com/NixOS/nixpkgs/pull/52942 is working around?

I was first suspecting it has something to do with the interaction between `9p` and `overlayfs` but then I made a curious observation that when I run a VM produced via:

```
nix-build nixos/ -A vm -I nixpkgs=/root/nixpkgs
```

It runs without issue using the same `overlayfs` over `9p` setup.

Any ideas what is different between running a test VM and my second directly built VM?
