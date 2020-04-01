From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: default `environment.homeBinInPath` to false"
Date: Wed, 01 Apr 2020 21:05:03 +0000
Message-ID: <83881.c607489256@nixpkgs.nixlore.dev>
In-Reply-To: <83881@nixpkgs.nixlore.dev>
References: <83881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83881#issuecomment-607489256
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to the "similar to other distro's" topic is a discussion that already occurred on discourse: https://discourse.nixos.org/t/why-i-switched-to-manjaro-linux/5903/22.

If we decide to include such a thing in nixos, people who want a more "batteries-included" experience can opt into importing a "profile", which will create a desktop environment with all the defaults taken from an opinionated distro.

E.g:
```
  imports = [
    ./hardware-configuration.nix
    <nixos/profiles/ubuntu>
  ];
```
Edit: this does create the overhead of trying to "keep-up-to-date" with the other distros. But at least for a user, they are able to get a gnome desktop, firefox, and many other applications with just one line instead of many.
