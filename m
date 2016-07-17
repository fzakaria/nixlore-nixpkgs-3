From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl updated too slowly for stable releases
Date: Sun, 17 Jul 2016 12:09:54 +0000
Message-ID: <17020.c233178997@nixpkgs.nixlore.dev>
In-Reply-To: <17020@nixpkgs.nixlore.dev>
References: <17020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17020#issuecomment-233178997
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error ("AttributeError: 'module' object has no attribute 'sslwrap'") might be due to something else though. (I don't see why that error would appear just because youtube-dl is "old".)

Btw, I successfully ran this in Ubuntu 16.04 (not 14.04... I only had 16.04 readily available):
```
$ curl https://nixos.org/nix/install | sh
...
$ nix-env -i youtube-dl
$ youtube-dl 'https://www.youtube.com/watch?v=ZBpkvR2-nQo2H'
[download success]
```
That was on the nixpkgs-unstable channel, `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion` => `"16.09pre86805.3223ef5"`.
