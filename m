From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom GUI is not shown
Date: Wed, 11 Jul 2018 21:02:12 +0000
Message-ID: <43350.c404308243@nixpkgs.nixlore.dev>
In-Reply-To: <43350@nixpkgs.nixlore.dev>
References: <43350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43350#issuecomment-404308243
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp Sorry about that. As the package is unfree, you'll need `allowUnfree = true;` in `~/.config/nixpkgs/config.nix` or `NIXPKGS_ALLOW_UNFREE=1` in your environment. So a complete standalone test case would be:

```
NIXPKGS_ALLOW_UNFREE=1 nix run -f https://github.com/nixos/nixpkgs/archive/master.tar.gz -u PATH zoom-us -c zoom-us
```
