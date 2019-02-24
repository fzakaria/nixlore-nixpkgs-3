From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda error: install method not compatible
Date: Sun, 24 Feb 2019 10:23:33 +0000
Message-ID: <56283.c466760108@nixpkgs.nixlore.dev>
In-Reply-To: <56283@nixpkgs.nixlore.dev>
References: <56283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56283#issuecomment-466760108
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You want `nixpkgs.conda` not `nixpkgs.pythonPackages.conda`.

This should put you in a (unfortunately extremely barren) shell where you can use conda:
```
nix run nixpkgs.conda --command conda-shell-4.3.31
```

I made a branch a while back that puts you inside a more fully feathered shell (the command is simply called `conda-shell` there): https://github.com/hedning/nixpkgs/commits/better-buildFHSUserEnv
