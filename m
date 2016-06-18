From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding NixOS option definitions with my own
Date: Sat, 18 Jun 2016 21:19:41 +0000
Message-ID: <16311.c226965496@nixpkgs.nixlore.dev>
In-Reply-To: <16311@nixpkgs.nixlore.dev>
References: <16311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16311#issuecomment-226965496
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can clone nixpkgs and do whatever changes you would like (services are defined in `nixos/modules/services`) locally. Then you just rebuild the system specifying your version of nixpkgs with
```
$ nixos-rebuild -I nixpkgs=<path-to-your-nixpkgs> switch
```
Now you can use the option you have added/modified.
