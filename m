From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Top-level nixpkgs-headless package set
Date: Mon, 11 Sep 2017 20:48:01 +0000
Message-ID: <29135.c328653875@nixpkgs.nixlore.dev>
In-Reply-To: <29135@nixpkgs.nixlore.dev>
References: <29135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29135#issuecomment-328653875
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, something like that. I was thinking along the lines of:

```nix
# headless-overlay.nix
self: super: {
  # blahblah, the same sort of thing that's currently in no-x-libs.nix today, probably fleshed out a bit
  attribute-to-appease-github-syntax-parser = true;
}
```
```nix
# all-packages.nix
{
  # ...

  headless-overlay = import headless-overlay.nix;

  # Hydra should build this
  headless = lowPrio (recurseIntoAttrs (import self.path { overlays = [ self.headless-overlay ]; }));

  # ...
}
```
```nix
# no-x-libs.nix
{
  # ...

  nixpkgs.overlays = pkgs.headless-overlay;
}
```

I'm not a fan of using `pkgs.path` but I don't know how to add an overlay to an existing package set. Apart from that, how does it sound?
