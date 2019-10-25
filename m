From: "cwiggs" <cwiggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin should support darwin
Date: Fri, 25 Oct 2019 00:28:22 +0000
Message-ID: <71689.c546152479@nixpkgs.nixlore.dev>
In-Reply-To: <71689@nixpkgs.nixlore.dev>
References: <71689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71689#issuecomment-546152479
X-GitHub-Login: cwiggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `firefox` and `firefox-devedition-bin` both point to the same nix expression when viewing them on https://nixos.org/nixos/packages.html?channel=nixpkgs-unstable, looking at the nix expression history [here](https://github.com/NixOS/nixpkgs/blob/91d5b3f07d27622ff620ff31fa5edce15a5822fa/pkgs/applications/networking/browsers/firefox/wrapper.nix#L180) is where I found that commit.

When I try and search for `firefox` it also doesn't seem to be available for darwin?
```
$ nix-env -qaP firefox
error: selector 'firefox' matches no derivations
```

I'm not familiar enough with nix to understand how this all works, so I'm a little lost, perhaps I'm doing something wrong?
