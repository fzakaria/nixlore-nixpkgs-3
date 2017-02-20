From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix overlays do not work as documented in nixpkgs manual
Date: Mon, 20 Feb 2017 17:26:40 +0000
Message-ID: <23016.c281137878@nixpkgs.nixlore.dev>
In-Reply-To: <23016@nixpkgs.nixlore.dev>
References: <23016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23016#issuecomment-281137878
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seppeljordan - the config has changed:
https://github.com/NixOS/nixpkgs/commit/7dacca324d9e86fe7f7fad450ec833c746f21415

cc @nbp - I can reproduce even without going through a file though:
```
NIX_PATH=nixpkgs-base=/home/tom/.nix-defexpr/channels/nixpkgs:nixpkgs=$PWD/x.nix nix-env -iA nixpkgs.hello2
```
fails. With `x.nix`:
```
let ov = self: super: {
    hello2 = self.hello;
};
in (import <nixpkgs-base> { overlays = [ ov ]; })
```
