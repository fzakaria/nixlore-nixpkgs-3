From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Mon, 15 Jun 2015 08:37:30 +0000
Message-ID: <7446.c111979237@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-111979237
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading all this, IMHO `packageOverrides` already provides all the power we need for per-package overrides. It does require a little much typing for the usual simple overrides; if need be, that could be extended e.g. by also having some simpler variant (example below), implemented via a transformation into `packageOverrides`. Personally I like that `packageOverrides` allows to uniformly express _exactly_ what one wants.

``` nix
simpleOverrides = {
  mpd.aacSupport = true;
  mpd.ffmpeg = ffmpeg-full;
  /*...*/
};
```

As for global overrides, IMO that's a bit deceiving thing, as people rarely truly want to enable e.g. aacSupport for _every_ package in the closure, as such changes come with a large cost of rebuilding most packages due to less-expected transitive dependencies (and repeating this after most channel bumps).
