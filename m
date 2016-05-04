From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium somehow tries to read `~/.nixpkgs/config.nix` during `nixos-rebuild build`
Date: Wed, 04 May 2016 19:27:14 +0000
Message-ID: <15225.c216974134@nixpkgs.nixlore.dev>
In-Reply-To: <15225@nixpkgs.nixlore.dev>
References: <15225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15225#issuecomment-216974134
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current suspicions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/update.nix#L4

``` nix
  inherit (import ../../../../../. {
    inherit system;
  })
```
