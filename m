From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-core-2013 and texlive-extra-2013 have conflicts
Date: Thu, 09 Jan 2014 10:26:55 +0000
Message-ID: <1477.c31918350@nixpkgs.nixlore.dev>
In-Reply-To: <1477@nixpkgs.nixlore.dev>
References: <1477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1477#issuecomment-31918350
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are not supposed to be installed next to each other. Instead, you have to create an aggregation of those texlive modules that you want, i.e. by adding:

```
myTexLive = texLiveAggregationFun {
  paths = [ texLive texLiveExtra ];
};
```

to your local overrides in `~/.nixpkgs/config.nix`.

This comment might be helpful, too: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L10335
