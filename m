From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document pinning nixpkgs in manual
Date: Mon, 26 Nov 2018 06:29:35 +0000
Message-ID: <27994.c441532302@nixpkgs.nixlore.dev>
In-Reply-To: <27994@nixpkgs.nixlore.dev>
References: <27994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27994#issuecomment-441532302
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can the documentation be updated to show you to pin the same nixpkgs to both the `configuration.nix` and the `nix.nixPath = [ "nixpkgs=??" ];`.

I currently have something like:

```
{ config, ... }:
  let pkgs = import ./nixpkgs { config.allowUnfree = true; }; in
  {
    nix.nixPath = [ "nixpkgs=/etc/nixos/nixpkgs" ];
  }
```

But I if instead I was using `https://github.com/nixos/nixpkgs/archive/ca2ba44cab47767c8127d1c8633e2b581644eb8f.tar.gz`, then how to get this used in the `nix.nixPath` `"nixpkgs=??"`?
