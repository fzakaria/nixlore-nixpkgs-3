From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: will not run OpenRA mods, due to it failing to detect Mono, even when installed
Date: Wed, 05 Dec 2018 09:15:28 +0000
Message-ID: <51555.c444414055@nixpkgs.nixlore.dev>
In-Reply-To: <51555@nixpkgs.nixlore.dev>
References: <51555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51555#issuecomment-444414055
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a Nix expression describing a modified appimage-run that will include mono.
You can use that anywhere you can use Nix expressions, like nix-build, nix-instantiate, overlays, and of course your configuration.nix too.

```nix
# Here's a module that will install this modified appimage-run for the user "fusion"
{ pkgs, ... }: {
  users.users.fusion.packages = [
    (pkgs.appimage-run.override {
      extraPkgs = p: with p; [ mono ];
    })
  ];
}
```
