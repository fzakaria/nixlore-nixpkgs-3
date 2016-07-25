From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and update DSP packages
Date: Mon, 25 Jul 2016 19:31:23 +0000
Message-ID: <17215.c235058927@nixpkgs.nixlore.dev>
In-Reply-To: <17215@nixpkgs.nixlore.dev>
References: <17215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17215#issuecomment-235058927
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't. I mean something like this in all-packages.nix:

``` nix
magnetophonPackages = {
  pluginUtils = callPackage ../...;
  lowShelfComp = callPackage ../...;
};
```

Then you can install packages with `nix-env -iA magnetophonPackages.pluginUtils`. The similar thing is done for `haskellPackages`, `gst_all`, etc.
