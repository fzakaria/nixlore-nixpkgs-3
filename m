From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 15:54:24 +0000
Message-ID: <2021.c40616480@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40616480
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, I don't like the idea of having multiple expressions for different flavours of packages (or different versions). It would be nice to have just one `firefox`.
I like the idea of flavours implemented, say, this way: each package has a set of options, like `config.*` now. But we need a way to specify some “preset” flavours. So we might put all the configuration of a package into an attrset instead and make those presets an attribute of the expression. So my `~/.nixpkgs/config.nix` will contain something like:

```
{
    git = pkgs.git.flavours.full;
    firefox = pkgs.firefox.flavours.default ∪ { hangouts = true; }; # what's the syntax for attr union?
}
```
