From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Wed, 25 Jan 2017 21:09:28 +0000
Message-ID: <16654.c275233644@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275233644
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current update:

I fixed `smokeping` (see https://github.com/teh/nixpkgs/tree/parnell/setcap-wrappers). For reasons unknown building `sudo` breaks on my laptop when it tries to access `/usr/bin`, so I cloned the repo from above on the test machine and run:

```
git clone https://github.com/teh/nixpkgs
cd nixpkgs
git checkout parnell/setcap-wrappers 
nixos-rebuild -I nixos=$PWD/nixos -I nixpkgs=$PWD switch
```

which is still building (and will be for a while)
