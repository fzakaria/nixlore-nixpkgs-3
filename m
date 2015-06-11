From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Encrypted root filesystem regression
Date: Thu, 11 Jun 2015 07:09:56 +0000
Message-ID: <7859.c111018474@nixpkgs.nixlore.dev>
In-Reply-To: <7859@nixpkgs.nixlore.dev>
References: <7859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7859#issuecomment-111018474
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

François-René Rideau notifications@github.com writes:

> Not sure whether 86e9279 is included, though. Probably not. Will
> try again...

I am using nixos-unstable channel and that fix is not included there
yet.  Not sure how long does it take for unstable to pick commits like
this, this commit has been in the master for some time already.

I simply copied the the cryptsetup.nix file from master to
/etc/nixos/cryptsetup.nix and in my /etc/nixos/configuration.nix
included the following:

  nixpkgs.config.packageOverrides = pkgs: {
    cryptsetup = pkgs.callPackage ./cryptsetup.nix {};
  };

This fixed the issue for me.
