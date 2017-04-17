From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Mon, 17 Apr 2017 20:02:04 +0000
Message-ID: <24964.c294574856@nixpkgs.nixlore.dev>
In-Reply-To: <24964@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#issuecomment-294574856
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a few more changes that I think take this out of WIP land.

I also ran a few tests for speed in a loop just to get a sense for how this performs.

On (the same across all tries) physical hardware (with VT-X etc.):

Before I merged `nixos-prepare-root` (in case that affected it negatively):
```
real	3m39.639s
real	3m38.517s
real	3m40.729s
(I got sick of waiting)
```

This PR:
```
real	0m22.107s
real	0m21.942s
real	0m22.242s
real	0m22.511s
real	0m22.127s
real	0m22.318s
real	0m22.215s
real	0m22.328s
real	0m22.200s
real	0m22.235s
```

On EC2:

I don't have exact measurements handy but my EC2 image builds were in the 25-30 minute range and are now in the 30s-1m range.
